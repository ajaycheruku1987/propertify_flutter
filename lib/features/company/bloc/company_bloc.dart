import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:propertify/core/app_cache_service.dart';
import 'package:propertify/core/service_locator.dart';
import 'package:propertify/features/company/models/create_company_response.dart';
import 'package:propertify/features/company/models/my_company_response_model.dart';
import 'package:propertify/features/company/models/company_review_model.dart';
import 'package:propertify/features/sales/repo/sales_repo.dart';
import '../repo/company_repository.dart';

part 'company_bloc.freezed.dart';
part 'company_event.dart';
part 'company_state.dart';

class CompanyBloc extends Bloc<CompanyEvent, CompanyState> {
  final CompanyRepository _repository;

  CompanyBloc(this._repository) : super(const CompanyState()) {
    on<_CompanyStarted>(_onStarted);
    on<_ResetState>(_onResetState);
    on<_CompanyNameChanged>(_onCompanyNameChanged);
    on<_CategoryChanged>(_onCategoryChanged);
    on<_AboutCompanyChanged>(_onAboutCompanyChanged);
    on<_SocialMediaPlatformSelected>(_onSocialMediaPlatformSelected);
    on<_SocialMediaUrlChanged>(_onSocialMediaUrlChanged);
    on<_AddressChanged>(_onAddressChanged);
    on<_GstNumberChanged>(_onGstNumberChanged);
    on<_ImageChanged>(_onImageChanged);
    on<_ValidateAndProceed>(_onValidateAndProceed);
    on<_CreateCompany>(_onCreateCompany);
    on<_UpdateCompany>(_onUpdateCompany);
    on<_GetMyCompany>(_onGetMyCompany);
    on<_GetUserCompany>(_onGetUserCompany);
    on<_InitializeForEdit>(_onInitializeForEdit);
    on<_DeleteCompany>(_onDeleteCompany);
    on<_GetCompanyReviews>(_onGetCompanyReviews);
    on<_SubmitCompanyReview>(_onSubmitCompanyReview);
    on<_DeleteCompanyReview>(_onDeleteCompanyReview);
  }

  void _onStarted(_CompanyStarted event, Emitter<CompanyState> emit) {
    emit(const CompanyState(isSuccess: false));
  }

  void _onResetState(_ResetState event, Emitter<CompanyState> emit) {
    emit(
      state.copyWith(
        isSuccess: false,
        isLoading: false,
        errorMessage: null,
        createCompanyResponse: null,
        companyName: '',
        selectedCategory: '',
        aboutCompany: '',
        address: '',
        city: '',
        state: '',
        gstNumber: '',
        selectedImage: null,
        websiteUrl: '',
        facebookUrl: '',
        instagramUrl: '',
        twitterUrl: '',
      ),
    );
  }

  void _onCompanyNameChanged(
    _CompanyNameChanged event,
    Emitter<CompanyState> emit,
  ) {
    emit(
      state.copyWith(
        companyName: event.companyName,
        isSuccess: false,
        isValid: _validateForm(state.copyWith(companyName: event.companyName)),
      ),
    );
  }

  void _onCategoryChanged(_CategoryChanged event, Emitter<CompanyState> emit) {
    emit(
      state.copyWith(
        selectedCategory: event.category,
        isSuccess: false,
        isValid: _validateForm(
          state.copyWith(selectedCategory: event.category),
        ),
      ),
    );
  }

  void _onAboutCompanyChanged(
    _AboutCompanyChanged event,
    Emitter<CompanyState> emit,
  ) {
    emit(state.copyWith(aboutCompany: event.aboutCompany, isSuccess: false));
  }

  void _onSocialMediaPlatformSelected(
    _SocialMediaPlatformSelected event,
    Emitter<CompanyState> emit,
  ) {
    emit(state.copyWith(selectedSocialMediaPlatform: event.platform));
  }

  void _onSocialMediaUrlChanged(
    _SocialMediaUrlChanged event,
    Emitter<CompanyState> emit,
  ) {
    switch (event.platform) {
      case 'Website':
        emit(state.copyWith(websiteUrl: event.url, isSuccess: false));
        break;
      case 'Facebook':
        emit(state.copyWith(facebookUrl: event.url, isSuccess: false));
        break;
      case 'Instagram':
        emit(state.copyWith(instagramUrl: event.url, isSuccess: false));
        break;
      case 'Twitter':
        emit(state.copyWith(twitterUrl: event.url, isSuccess: false));
        break;
      case 'YouTube':
        emit(state.copyWith(youtubeUrl: event.url, isSuccess: false));
        break;
    }
  }

  void _onAddressChanged(_AddressChanged event, Emitter<CompanyState> emit) {
    emit(
      state.copyWith(
        address: event.address,
        city: event.city,
        state: event.state,
        latitude: event.latitude,
        longitude: event.longitude,
        isSuccess: false,
      ),
    );
  }

  void _onGstNumberChanged(
    _GstNumberChanged event,
    Emitter<CompanyState> emit,
  ) {
    emit(state.copyWith(gstNumber: event.gstNumber, isSuccess: false));
  }

  void _onImageChanged(_ImageChanged event, Emitter<CompanyState> emit) {
    emit(state.copyWith(selectedImage: event.image, isSuccess: false));
  }

  void _onValidateAndProceed(
    _ValidateAndProceed event,
    Emitter<CompanyState> emit,
  ) {
    if (_validateForm(state)) {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      emit(state.copyWith(isLoading: false, isValid: true));
    } else {
      emit(
        state.copyWith(
          errorMessage: 'Please fill all required fields',
          isValid: false,
        ),
      );
    }
  }

  bool _validateForm(CompanyState state) {
    return state.companyName.isNotEmpty && state.selectedCategory.isNotEmpty;
  }

  Future<void> _onCreateCompany(
    _CreateCompany event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    try {
      // Validate required fields
      if (state.companyName.isEmpty) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: 'Company name is required',
          ),
        );
        return;
      }

      if (state.selectedCategory.isEmpty) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: 'Category is required',
          ),
        );
        return;
      }

      // Call repository to create company with all data
      final createCompanyResponse = await _repository.createCompany(
        companyName: state.companyName,
        category: state.selectedCategory,
        address: state.address,
        city: state.city,
        state: state.state,
        aboutCompany: state.aboutCompany.isNotEmpty ? state.aboutCompany : null,
        websiteUrl: state.websiteUrl.isNotEmpty ? state.websiteUrl : null,
        facebookUrl: state.facebookUrl.isNotEmpty ? state.facebookUrl : null,
        instagramUrl: state.instagramUrl.isNotEmpty ? state.instagramUrl : null,
        twitterUrl: state.twitterUrl.isNotEmpty ? state.twitterUrl : null,
        youtubeUrl: state.youtubeUrl.isNotEmpty ? state.youtubeUrl : null,
        gstNumber: state.gstNumber.isNotEmpty ? state.gstNumber : null,
        image: state.selectedImage,
      );

      createCompanyResponse.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.message),
        ),
        (right) => emit(
          state.copyWith(
            isLoading: false,
            createCompanyResponse: right,
            isSuccess: true,
            errorMessage: null,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to create company: $e',
        ),
      );
    }
  }

  Future<void> _onUpdateCompany(
    _UpdateCompany event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    try {
      final updateCompanyResponse = await _repository.updateCompany(
        companyId: event.companyId,
        companyName: event.companyName ?? state.companyName,
        category: event.category ?? state.selectedCategory,
        address: event.address ?? state.address,
        city: event.city ?? state.city,
        state: event.state ?? state.state,
        aboutCompany: (event.aboutCompany ?? state.aboutCompany).isNotEmpty ? (event.aboutCompany ?? state.aboutCompany) : null,
        websiteUrl: (event.websiteUrl ?? state.websiteUrl).isNotEmpty ? (event.websiteUrl ?? state.websiteUrl) : null,
        facebookUrl: (event.facebookUrl ?? state.facebookUrl).isNotEmpty ? (event.facebookUrl ?? state.facebookUrl) : null,
        instagramUrl: (event.instagramUrl ?? state.instagramUrl).isNotEmpty ? (event.instagramUrl ?? state.instagramUrl) : null,
        twitterUrl: (event.twitterUrl ?? state.twitterUrl).isNotEmpty ? (event.twitterUrl ?? state.twitterUrl) : null,
        youtubeUrl: (event.youtubeUrl ?? state.youtubeUrl).isNotEmpty ? (event.youtubeUrl ?? state.youtubeUrl) : null,
        gstNumber: (event.gstNumber ?? state.gstNumber).isNotEmpty ? (event.gstNumber ?? state.gstNumber) : null,
        image: state.selectedImage,
      );

      updateCompanyResponse.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.message),
        ),
        (right) => emit(
          state.copyWith(
            isLoading: false,
            myCompany: right,
            userCompany: right,
            isSuccess: true,
            errorMessage: null,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to update company: $e',
        ),
      );
    }
  }

  void _onInitializeForEdit(
    _InitializeForEdit event,
    Emitter<CompanyState> emit,
  ) {
    final company = event.company;
    emit(
      state.copyWith(
        isLoading: false,
        isSuccess: false,
        errorMessage: null,
        companyName: company.companyName ?? '',
        selectedCategory: company.category ?? '',
        aboutCompany: company.about ?? '',
        address: company.address ?? '',
        city: company.city ?? '',
        state: company.state ?? '',
        gstNumber: '',
        facebookUrl: company.facebookUrl ?? '',
        instagramUrl: company.instagramUrl ?? '',
        twitterUrl: company.twitterUrl ?? '',
        websiteUrl: company.websiteUrl ?? '',
        youtubeUrl: company.youtubeUrl ?? '',
      ),
    );
  }

  Future<void> _onGetMyCompany(
    _GetMyCompany event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _repository.getMyCompany();

    result.fold(
      (failure) {
        final bool isNotFound =
            failure.message.toLowerCase().contains('not found');
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: isNotFound ? null : failure.message,
            myCompany: null,
          ),
        );
      },
      (myCompany) =>
          emit(state.copyWith(isLoading: false, myCompany: myCompany)),
    );
  }

  Future<void> _onGetUserCompany(
    _GetUserCompany event,
    Emitter<CompanyState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        isSuccess: false,
      ),
    );

    final result = await _repository.getUserCompany(event.userId);

    result.fold(
      (failure) {
        final bool isNotFound =
            failure.message.toLowerCase().contains('not found');
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: isNotFound ? null : failure.message,
            userCompany: null,
          ),
        );
      },
      (companies) {
        final company = companies.isNotEmpty ? companies.first : null;
        emit(
          state.copyWith(
            isLoading: false,
            userCompany: company,
          ),
        );
        if (company != null && company.id != null && company.id!.isNotEmpty) {
          add(CompanyEvent.getCompanyReviews(companyId: company.id!));
        }
      },
    );
  }

  Future<void> _onDeleteCompany(
    _DeleteCompany event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _repository.deleteCompany(companyId: event.companyId);

    await result.fold(
      (failure) async {
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (success) async {
        try {
          final userId = serviceLocator<AppCacheService>().customerAccountId;
          if (userId != null && userId.isNotEmpty) {
            final salesRepo = serviceLocator<SalesRepo>();
            final projectsResult = await salesRepo.getSalesProjectsByUserId(userId: userId);
            projectsResult.fold(
              (_) {},
              (salesModel) async {
                final projects = salesModel.salerecords ?? [];
                for (final project in projects) {
                  if (project.id != null && project.id!.isNotEmpty) {
                    await salesRepo.deleteSalesProject(projectId: project.id!);
                  }
                }
              },
            );
          }
        } catch (_) {}

        emit(
          state.copyWith(
            isLoading: false,
            myCompany: null,
            userCompany: null,
            isSuccess: true,
            errorMessage: 'Company deleted successfully',
          ),
        );
      },
    );
  }

  Future<void> _onGetCompanyReviews(
    _GetCompanyReviews event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(reviewsLoading: true));
    final result = await _repository.getCompanyReviews(event.companyId);
    result.fold(
      (failure) => emit(state.copyWith(reviewsLoading: false)),
      (resultMap) => emit(
        state.copyWith(
          reviewsLoading: false,
          companyReviews: resultMap['reviews'] as List<CompanyReviewModel>,
          companyAverageRating:
              (resultMap['average_rating'] as num?)?.toDouble() ?? 0.0,
          companyTotalReviews:
              (resultMap['total_reviews'] as num?)?.toInt() ?? 0,
          myReview: resultMap['my_review'] as CompanyReviewModel?,
        ),
      ),
    );
  }

  Future<void> _onSubmitCompanyReview(
    _SubmitCompanyReview event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(reviewsLoading: true));
    final result = await _repository.submitCompanyReview(
      companyId: event.companyId,
      rating: event.rating,
      reviewText: event.reviewText,
    );
    result.fold(
      (failure) => emit(state.copyWith(
        reviewsLoading: false,
        errorMessage: failure.message,
      )),
      (newReview) {
        final updatedList =
            List<CompanyReviewModel>.from(state.companyReviews);
        final index = updatedList.indexWhere(
          (r) => r.id == newReview.id || r.userId == newReview.userId,
        );
        if (index != -1) {
          updatedList[index] = newReview;
        } else {
          updatedList.insert(0, newReview);
        }
        emit(state.copyWith(
          reviewsLoading: false,
          companyReviews: updatedList,
          myReview: newReview,
        ));
        if (state.userCompany?.id != null) {
          add(CompanyEvent.getCompanyReviews(companyId: state.userCompany!.id!));
        }
        if (state.userCompany?.userId != null) {
          add(CompanyEvent.getUserCompany(userId: state.userCompany!.userId!));
        }
      },
    );
  }

  Future<void> _onDeleteCompanyReview(
    _DeleteCompanyReview event,
    Emitter<CompanyState> emit,
  ) async {
    emit(state.copyWith(reviewsLoading: true));
    final result = await _repository.deleteCompanyReview(
      companyId: event.companyId,
      reviewId: event.reviewId,
    );
    result.fold(
      (failure) => emit(state.copyWith(
        reviewsLoading: false,
        errorMessage: failure.message,
      )),
      (success) {
        final updatedList = state.companyReviews
            .where((r) => r.id != event.reviewId)
            .toList();
        emit(
          state.copyWith(
            reviewsLoading: false,
            companyReviews: updatedList,
            myReview: null,
          ),
        );
        if (state.userCompany?.id != null) {
          add(CompanyEvent.getCompanyReviews(companyId: state.userCompany!.id!));
        }
        if (state.userCompany?.userId != null) {
          add(CompanyEvent.getUserCompany(userId: state.userCompany!.userId!));
        }
      },
    );
  }
}
