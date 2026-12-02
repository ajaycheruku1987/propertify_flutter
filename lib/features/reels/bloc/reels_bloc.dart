import 'dart:io';
import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:propertify/features/reels/models/reel_response_model.dart';

import '../../../core/failure.dart';
import '../../../core/notify_message.dart';
import '../models/reel_model.dart';
import '../models/create_reel_model.dart';
import '../models/reel_comment_model.dart';
import '../repo/reels_repo.dart';
import '../../home/bloc/home_bloc.dart';

part 'reels_bloc.freezed.dart';
part 'reels_event.dart';
part 'reels_state.dart';

class ReelsBloc extends Bloc<ReelsEvent, ReelsState> {
  final ReelsRepo _repo;
  final HomeBloc _homeBloc;
  Timer? _suggestionTimer;

  ReelsBloc(this._repo, this._homeBloc) : super(const ReelsState()) {
    on<_GetReelsEvent>(_onGetReelsEvent);
    on<_IsLoading>(_onIsLoading);
    on<_UpdateReelDetailsEvent>(_onUpdateReelDetailsEvent);
    on<_CreateReelEvent>(_onCreateReelEvent);
    on<_ToggleLikeReel>(_onToggleLikeReel);
    on<_GetReelComments>(_onGetReelComments);
    on<_AddCommentToReel>(_onAddCommentToReel);
    on<_RecordReelView>(_onRecordReelView);
    on<_LoadOtherUserReels>(_onLoadOtherUserReels);
    on<_DeleteReel>(_onDeleteReel);
    on<ReelsEvent>((event, emit) async {
      await event.maybeWhen(
        deleteReelComment: (reelId, commentId) =>
            _onDeleteReelComment(reelId, commentId, emit),
        orElse: () {},
      );
    });
    on<_GetMyReels>(_onGetMyReels);
    on<_GetSearchSuggestions>(_onGetSearchSuggestions);
    on<_ShareReel>(_onShareReel);
    on<_Reset>(_onReset);
  }

  void _onReset(_Reset event, Emitter<ReelsState> emit) {
    emit(const ReelsState());
  }

  void _onIsLoading(_IsLoading event, Emitter<ReelsState> emit) {
    emit(_mergeState(isLoading: true));
  }

  Future<void> _onGetReelsEvent(
    _GetReelsEvent event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      final bool isNewSearch = (event.skip ?? 0) == 0;
      
      if (isNewSearch) {
        emit(
          _mergeState(
            isLoading: true,
            isError: false,
            searchQuery: event.search ?? '',
            selectedCategories: event.categories,
            radiusKm: event.radiusKm,
            sortBy: event.sortBy,
            reelsList: const <ReelResponseModel>[],
            currentOffset: 0,
            hasMoreData: true,
          ),
        );
      } else {
        emit(_mergeState(isLoading: true, isError: false));
      }

      final String? search = isNewSearch ? event.search : state.searchQuery;
      final bool hasSearch = search != null && search.trim().isNotEmpty;

      final Either<Failure, List<ReelResponseModel>> reelsEither = await _repo
          .getReels(
            skip: event.skip ?? 0,
            limit: event.limit,
            latitude: hasSearch ? null : _homeBloc.state.currentLat,
            longitude: hasSearch ? null : _homeBloc.state.currentLng,
            search: search,
            categories: isNewSearch ? (event.categories ?? state.selectedCategories) : state.selectedCategories,
            radiusKm: isNewSearch ? (event.radiusKm ?? state.radiusKm) : state.radiusKm,
            sortBy: isNewSearch ? (event.sortBy ?? state.sortBy) : state.sortBy,
          );

      reelsEither.fold(
        (failure) {
          emit(
            _mergeState(
              isLoading: false,
              isError: true,
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (reels) {
          final int offset = event.skip ?? 0;
          final bool hasMoreData = reels.isNotEmpty;

          final List<ReelResponseModel> updatedList = [
            if (offset > 0) ...state.reelsList,
            ...reels,
          ];

          emit(
            _mergeState(
              isLoading: false,
              reelsList: updatedList,
              currentOffset: offset + reels.length,
              hasMoreData: hasMoreData,
              notifyStatus: NotifyStatus(message: 'Reels loaded successfully'),
            ),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          isLoading: false,
          isError: true,
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  void _onUpdateReelDetailsEvent(
    _UpdateReelDetailsEvent event,
    Emitter<ReelsState> emit,
  ) {
    emit(_mergeState(createReelModel: event.createReelModel));
  }

  Future<void> _onCreateReelEvent(
    _CreateReelEvent event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      emit(_mergeState(isLoading: true));

      final Either<Failure, ReelResponseModel> result = await _repo.createReel(
        videoFile: event.videoFile,
        description: event.description,
        category: event.category,
        location: event.location,
        city: event.city,
        state: event.state,
        address: event.address,
        latitude: event.latitude,
        longitude: event.longitude,
        isPromoted: event.isPromoted,
        promotedUntil: event.promotedUntil,
      );

      result.fold(
        (failure) {
          emit(
            _mergeState(
              isLoading: false,
              isError: true,
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (reel) {
          emit(
            _mergeState(
              isLoading: false,
              isSuccess: true,
              notifyStatus: NotifyStatus(
                message: 'Reel created successfully',
                type: NotifyType.success,
              ),
              createReelModel: null, // Clear the draft
            ),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          isLoading: false,
          isError: true,
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onToggleLikeReel(
    _ToggleLikeReel event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      // Optimistic update - update UI immediately
      final updatedReelsList = state.reelsList.map((reel) {
        if (reel.id == event.reelId) {
          final bool wasLiked = reel.isLiked == true;
          final int currentCount = reel.likesCount ?? 0;
          return reel.copyWith(
            isLiked: !wasLiked,
            likesCount: wasLiked ? currentCount - 1 : currentCount + 1,
          );
        }
        return reel;
      }).toList();

      emit(_mergeState(reelsList: updatedReelsList));

      // Call API
      final result = await _repo.toggleLikeReel(reelId: event.reelId);

      result.fold(
        (failure) {
          // Revert on failure
          emit(_mergeState(reelsList: state.reelsList));
          emit(
            _mergeState(
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (success) {
          // API call successful, state already updated
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onGetReelComments(
    _GetReelComments event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      emit(_mergeState(commentsLoading: true));

      final result = await _repo.getReelComments(reelId: event.reelId);

      result.fold(
        (failure) {
          emit(
            _mergeState(
              commentsLoading: false,
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (comments) {
          final sorted = _groupReelComments(comments);
          emit(_mergeState(commentsLoading: false, reelComments: sorted));
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          commentsLoading: false,
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  List<ReelCommentModel> _groupReelComments(List<ReelCommentModel> comments) {
    if (comments.isEmpty) return [];

    // 1. Sort by date ascending to process chronologically
    final all = List<ReelCommentModel>.from(comments);
    all.sort((a, b) => (a.createdAt ?? '').compareTo(b.createdAt ?? ''));

    final List<ReelCommentModel> roots = [];
    final Map<String, List<ReelCommentModel>> repliesMap = {};

    for (var comment in all) {
      final text = (comment.comment ?? '').trim();
      if (text.startsWith('@')) {
        final parts = text.split(' ');
        // Clean mention: @Swathi, -> swathi
        String mention = parts[0].substring(1).toLowerCase();
        mention = mention.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
        
        // Find the latest potential parent in the root list
        ReelCommentModel? parent;
        for (var i = roots.length - 1; i >= 0; i--) {
          final rootUsername = (roots[i].username ?? '').toLowerCase().replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
          if (rootUsername == mention) {
            parent = roots[i];
            break;
          }
        }

        if (parent != null && parent.id != null) {
          repliesMap.putIfAbsent(parent.id!, () => []).add(comment);
        } else {
          // If no parent found, treat it as a root
          roots.add(comment);
        }
      } else {
        roots.add(comment);
      }
    }

    // 2. Sort threads by LATEST activity (newest reply or root time) Descending
    roots.sort((a, b) {
      String latestA = a.createdAt ?? '';
      if (a.id != null && repliesMap.containsKey(a.id) && repliesMap[a.id]!.isNotEmpty) {
        latestA = repliesMap[a.id]!.last.createdAt ?? latestA;
      }
      
      String latestB = b.createdAt ?? '';
      if (b.id != null && repliesMap.containsKey(b.id) && repliesMap[b.id]!.isNotEmpty) {
        latestB = repliesMap[b.id]!.last.createdAt ?? latestB;
      }
      
      return latestB.compareTo(latestA);
    });
    
    // 3. Flatten threads
    final List<ReelCommentModel> result = [];
    for (var root in roots) {
      result.add(root);
      if (root.id != null && repliesMap.containsKey(root.id)) {
        result.addAll(repliesMap[root.id]!);
      }
    }
    return result;
  }

  Future<void> _onAddCommentToReel(
    _AddCommentToReel event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      final result = await _repo.addCommentToReel(
        reelId: event.reelId,
        text: event.text,
      );

      result.fold(
        (failure) {
          emit(
            _mergeState(
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (newComment) {
          // Add the new comment and re-group
          final updatedComments = _groupReelComments([...state.reelComments, newComment]);

          // Update the commentsCount in the reel
          final updatedReelsList = state.reelsList.map((reel) {
            if (reel.id == event.reelId) {
              return reel.copyWith(
                commentsCount: (reel.commentsCount ?? 0) + 1,
              );
            }
            return reel;
          }).toList();

          emit(
            _mergeState(
              reelComments: updatedComments,
              reelsList: updatedReelsList,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onDeleteReelComment(
    String reelId,
    String commentId,
    Emitter<ReelsState> emit,
  ) async {
    try {
      final result = await _repo.deleteReelComment(
        reelId: reelId,
        commentId: commentId,
      );

      result.fold(
        (failure) {
          emit(
            _mergeState(
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (success) {
          // Update the commentsCount in the reel
          final updatedReelsList =
              state.reelsList.map((reel) {
                if (reel.id == reelId) {
                  final int currentCount = reel.commentsCount ?? 0;
                  return reel.copyWith(
                    commentsCount: currentCount > 0 ? currentCount - 1 : 0,
                  );
                }
                return reel;
              }).toList();

          final updatedMyReels =
              state.myReels.map((reel) {
                if (reel.id == reelId) {
                  final int currentCount = reel.commentsCount ?? 0;
                  return reel.copyWith(
                    commentsCount: currentCount > 0 ? currentCount - 1 : 0,
                  );
                }
                return reel;
              }).toList();

          final updatedOtherUserReels =
              state.otherUserReels.map((reel) {
                if (reel.id == reelId) {
                  final int currentCount = reel.commentsCount ?? 0;
                  return reel.copyWith(
                    commentsCount: currentCount > 0 ? currentCount - 1 : 0,
                  );
                }
                return reel;
              }).toList();

          final List<ReelCommentModel> updatedComments =
              state.reelComments.where((c) => c.id != commentId).toList();
          final List<ReelCommentModel> sortedComments = _groupReelComments(
            updatedComments,
          );

          emit(
            _mergeState(
              reelComments: sortedComments,
              reelsList: updatedReelsList,
              myReels: updatedMyReels,
              otherUserReels: updatedOtherUserReels,
              notifyStatus: NotifyStatus(
                message: 'Comment deleted successfully',
                type: NotifyType.success,
              ),
            ),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onRecordReelView(
    _RecordReelView event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      // Call API to record view (fire and forget)
      final result = await _repo.recordReelView(reelId: event.reelId);

      result.fold(
        (failure) {
          debugPrint('Error recording reel view: ${failure.message}');
        },
        (success) {
          // Optionally update the view count in the local state
          final updatedReelsList = state.reelsList.map((reel) {
            if (reel.id == event.reelId) {
              return reel.copyWith(viewsCount: (reel.viewsCount ?? 0) + 1);
            }
            return reel;
          }).toList();

          emit(_mergeState(reelsList: updatedReelsList));
        },
      );
    } catch (e) {
      debugPrint('Error recording reel view: $e');
      // Silently fail - view tracking should not disrupt user experience
    }
  }

  void _onLoadOtherUserReels(
    _LoadOtherUserReels event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      emit(_mergeState(
        isLoadingOtherUserReels: true,
        otherUserReels: state.otherUserReels,
      ));

      final result = await _repo.getUserReels(userId: event.userId);

      result.fold(
        (failure) {
          emit(
            _mergeState(
              isLoadingOtherUserReels: false,
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (reels) {
          emit(
            _mergeState(isLoadingOtherUserReels: false, otherUserReels: reels),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          isLoadingOtherUserReels: false,
          notifyStatus: NotifyStatus(
            message: 'Failed to load reels',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onDeleteReel(
    _DeleteReel event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      final result = await _repo.deleteReel(reelId: event.reelId);

      result.fold(
        (failure) {
          emit(
            _mergeState(
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (success) {
          // Remove from all lists
          final updatedReels = state.reelsList
              .where((reel) => reel.id != event.reelId)
              .toList();

          final updatedOtherUserReels = state.otherUserReels
              .where((reel) => reel.id != event.reelId)
              .toList();

          final updatedMyReels = state.myReels
              .where((reel) => reel.id != event.reelId)
              .toList();

          emit(
            _mergeState(
              reelsList: updatedReels,
              otherUserReels: updatedOtherUserReels,
              myReels: updatedMyReels,
              notifyStatus: NotifyStatus(
                message: 'Reel deleted successfully',
                type: NotifyType.success,
              ),
            ),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          notifyStatus: NotifyStatus(
            message: 'An error occurred: ${e.toString()}',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onShareReel(
    _ShareReel event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      final res = await _repo.shareReel(reelId: event.reelId);
      final int? serverShareCount = res.fold((l) => null, (r) => r);

      final updatedList = state.reelsList.map((reel) {
        if (reel.id == event.reelId) {
          final newCount = serverShareCount ?? ((reel.sharesCount ?? 0) + 1);
          return reel.copyWith(sharesCount: newCount);
        }
        return reel;
      }).toList();

      final updatedMyReels = state.myReels.map((reel) {
        if (reel.id == event.reelId) {
          final newCount = serverShareCount ?? ((reel.sharesCount ?? 0) + 1);
          return reel.copyWith(sharesCount: newCount);
        }
        return reel;
      }).toList();

      final updatedOtherReels = state.otherUserReels.map((reel) {
        if (reel.id == event.reelId) {
          final newCount = serverShareCount ?? ((reel.sharesCount ?? 0) + 1);
          return reel.copyWith(sharesCount: newCount);
        }
        return reel;
      }).toList();

      emit(
        _mergeState(
          reelsList: updatedList,
          myReels: updatedMyReels,
          otherUserReels: updatedOtherReels,
        ),
      );
    } catch (e) {
      debugPrint('Error sharing reel: $e');
    }
  }

  Future<void> _onGetMyReels(
    _GetMyReels event,
    Emitter<ReelsState> emit,
  ) async {
    try {
      emit(_mergeState(isLoadingMyReels: true));

      final result = await _repo.getMyReels();

      result.fold(
        (failure) {
          emit(
            _mergeState(
              isLoadingMyReels: false,
              notifyStatus: NotifyStatus(
                message: failure.message,
                type: NotifyType.error,
              ),
            ),
          );
        },
        (reels) {
          emit(_mergeState(isLoadingMyReels: false, myReels: reels));
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          isLoadingMyReels: false,
          notifyStatus: NotifyStatus(
            message: 'Failed to load my reels',
            type: NotifyType.error,
          ),
        ),
      );
    }
  }

  Future<void> _onGetSearchSuggestions(
    _GetSearchSuggestions event,
    Emitter<ReelsState> emit,
  ) async {
    if (event.query.isEmpty) {
      _suggestionTimer?.cancel();
      emit(_mergeState(searchSuggestions: const <ReelResponseModel>[]));
      return;
    }

    _suggestionTimer?.cancel();

    // Completer to wait for debounce
    final completer = Completer<void>();
    _suggestionTimer = Timer(const Duration(milliseconds: 500), () {
      completer.complete();
    });

    await completer.future;

    try {
      emit(_mergeState(suggestionsLoading: true));

      final Either<Failure, List<ReelResponseModel>> result = await _repo
          .getReels(skip: 0, limit: 10, search: event.query);

      result.fold(
        (failure) {
          emit(
            _mergeState(
              suggestionsLoading: false,
              searchSuggestions: const <ReelResponseModel>[],
            ),
          );
        },
        (reels) {
          final String query = event.query.toLowerCase();
          final List<ReelResponseModel> filteredSuggestions = reels.where((
            reel,
          ) {
            final String description = (reel.description ?? '').toLowerCase();
            final String location = (reel.location ?? '').toLowerCase();
            final String username = (reel.owner?.username ?? '').toLowerCase();
            final String name =
                '${reel.owner?.firstName ?? ''} ${reel.owner?.lastName ?? ''}'
                    .toLowerCase();

            return description.contains(query) ||
                location.contains(query) ||
                username.contains(query) ||
                name.contains(query);
          }).toList();

          emit(
            _mergeState(
              suggestionsLoading: false,
              searchSuggestions: filteredSuggestions,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        _mergeState(
          suggestionsLoading: false,
          searchSuggestions: const <ReelResponseModel>[],
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _suggestionTimer?.cancel();
    return super.close();
  }

  ReelsState _mergeState({
    bool? isLoading,
    bool? isError,
    bool? isSuccess,
    ReelModel? reelDetails,
    List<ReelResponseModel>? reelsList,
    int? currentOffset,
    bool? hasMoreData,
    NotifyStatus? notifyStatus,
    CreateReelModel? createReelModel,
    List<ReelCommentModel>? reelComments,
    bool? commentsLoading,
    List<ReelResponseModel>? otherUserReels,
    bool? isLoadingOtherUserReels,
    List<ReelResponseModel>? myReels,
    bool? isLoadingMyReels,
    String? searchQuery,
    List<String>? selectedCategories,
    double? radiusKm,
    String? sortBy,
    List<ReelResponseModel>? searchSuggestions,
    bool? suggestionsLoading,
  }) {
    return ReelsState(
      isLoading: isLoading ?? state.isLoading,
      isError: isError ?? state.isError,
      isSuccess: isSuccess ?? state.isSuccess,
      reelDetails: reelDetails ?? state.reelDetails,
      reelsList: reelsList ?? state.reelsList,
      currentOffset: currentOffset ?? state.currentOffset,
      hasMoreData: hasMoreData ?? state.hasMoreData,
      notifyStatus: notifyStatus ?? state.notifyStatus,
      createReelModel: createReelModel ?? state.createReelModel,
      reelComments: reelComments ?? state.reelComments,
      commentsLoading: commentsLoading ?? state.commentsLoading,
      otherUserReels: otherUserReels ?? state.otherUserReels,
      isLoadingOtherUserReels:
          isLoadingOtherUserReels ?? state.isLoadingOtherUserReels,
      myReels: myReels ?? state.myReels,
      isLoadingMyReels: isLoadingMyReels ?? state.isLoadingMyReels,
      searchQuery: searchQuery ?? state.searchQuery,
      selectedCategories: selectedCategories ?? state.selectedCategories,
      radiusKm: radiusKm ?? state.radiusKm,
      sortBy: sortBy ?? state.sortBy,
      searchSuggestions: searchSuggestions ?? state.searchSuggestions,
      suggestionsLoading: suggestionsLoading ?? state.suggestionsLoading,
    );
  }
}
