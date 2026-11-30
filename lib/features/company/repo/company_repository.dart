import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:propertify/core/api_request/api_request.dart';
import 'package:propertify/core/app_cache_service.dart';
import 'package:propertify/core/failure.dart';
import 'package:propertify/core/service_locator.dart';
import 'package:propertify/features/company/models/create_company_response.dart';
import 'package:propertify/features/company/models/my_company_response_model.dart';
import 'package:propertify/features/company/models/company_review_model.dart';
import 'package:propertify/utils/extensions/http_extension.dart';
import 'package:http_parser/http_parser.dart';
// import 'package:propertify/core/services/meta_service.dart'; // moved to backend

abstract class CompanyRepository {
  Future<Either<Failure, dynamic>> createCompany({
    required String companyName,
    required String category,
    required String address,
    required String city,
    required String state,
    String? aboutCompany,
    String? websiteUrl,
    String? facebookUrl,
    String? instagramUrl,
    String? twitterUrl,
    String? youtubeUrl,
    XFile? image,
    String? gstNumber,
  });

  Future<Either<Failure, dynamic>> updateCompany({
    required String companyId,
    String? companyName,
    String? category,
    String? address,
    String? city,
    String? state,
    String? aboutCompany,
    String? websiteUrl,
    String? facebookUrl,
    String? instagramUrl,
    String? twitterUrl,
    String? youtubeUrl,
    XFile? image,
    String? gstNumber,
  });

  Future<List<String>> getCategories();

  Future<Either<Failure, MyCompanyResponseModel>> getMyCompany();
  Future<Either<Failure, List<MyCompanyResponseModel>>> getUserCompany(
    String userId,
  );
  Future<Either<Failure, dynamic>> deleteCompany({required String companyId});
  Future<Either<Failure, Map<String, dynamic>>> getCompanyReviews(
    String companyId,
  );
  Future<Either<Failure, CompanyReviewModel>> submitCompanyReview({
    required String companyId,
    required int rating,
    required String reviewText,
  });
  Future<Either<Failure, bool>> deleteCompanyReview({
    required String companyId,
    required String reviewId,
  });
}

class CompanyRepositoryImpl implements CompanyRepository {
  final ApiRequest _apiRequest = serviceLocator<ApiRequest>();
  final AppCacheService _appCacheService = serviceLocator<AppCacheService>();

  @override
  Future<Either<Failure, dynamic>> createCompany({
    required String companyName,
    required String category,
    required String address,
    required String city,
    required String state,
    String? aboutCompany,
    String? websiteUrl,
    String? facebookUrl,
    String? instagramUrl,
    String? twitterUrl,
    String? youtubeUrl,
    XFile? image,
    String? gstNumber,
  }) async {
    try {
      final Map<String, dynamic> formDataMap = {
        'company_name': companyName,
        'category': category,
        'address': address,
        'city': city,
        'state': state,
      };

      if (aboutCompany != null) formDataMap['about'] = aboutCompany;
      if (websiteUrl != null) formDataMap['website_url'] = websiteUrl;
      if (facebookUrl != null) formDataMap['facebook_url'] = facebookUrl;
      if (instagramUrl != null) formDataMap['instagram_url'] = instagramUrl;
      if (twitterUrl != null) formDataMap['twitter_url'] = twitterUrl;
      if (youtubeUrl != null) {
        formDataMap['youtube_url'] = youtubeUrl;
        await _appCacheService.saveSocialLinks(youtubeUrl: youtubeUrl);
      }
      if (gstNumber != null) formDataMap['gst_number'] = gstNumber;

      if (image != null) {
        formDataMap['image'] = await MultipartFile.fromFile(
          image.path,
          filename: image.name,
          contentType: MediaType('image', image.path.split('.').last),
        );
      }

      final formData = FormData.fromMap(formDataMap);

      final response = await _apiRequest.post('/companies', data: formData);

      final responseData = await response.getResponse();
      return responseData.fold((failure) => Left(failure), (right) {
        var createCompanyResponse = CreateCompanyResponse.fromJson(right);

        if (youtubeUrl != null && (createCompanyResponse.youtubeUrl == null || createCompanyResponse.youtubeUrl!.isEmpty)) {
          createCompanyResponse = createCompanyResponse.copyWith(youtubeUrl: youtubeUrl);
        } else if (createCompanyResponse.youtubeUrl != null && createCompanyResponse.youtubeUrl!.isNotEmpty) {
          _appCacheService.saveSocialLinks(youtubeUrl: createCompanyResponse.youtubeUrl);
        } else {
          final cachedYoutube = _appCacheService.getSocialLinks()['youtube_url'];
          if (cachedYoutube != null && cachedYoutube.isNotEmpty) {
            createCompanyResponse = createCompanyResponse.copyWith(youtubeUrl: cachedYoutube);
          }
        }

        return Right(createCompanyResponse);
      });
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> updateCompany({
    required String companyId,
    String? companyName,
    String? category,
    String? address,
    String? city,
    String? state,
    String? aboutCompany,
    String? websiteUrl,
    String? facebookUrl,
    String? instagramUrl,
    String? twitterUrl,
    String? youtubeUrl,
    XFile? image,
    String? gstNumber,
  }) async {
    try {
      final Map<String, dynamic> formDataMap = {};

      if (companyName != null) formDataMap['company_name'] = companyName;
      if (category != null) formDataMap['category'] = category;
      if (address != null) formDataMap['address'] = address;
      if (city != null) formDataMap['city'] = city;
      if (state != null) formDataMap['state'] = state;
      if (aboutCompany != null) formDataMap['about'] = aboutCompany;
      if (websiteUrl != null) formDataMap['website_url'] = websiteUrl;
      if (facebookUrl != null) formDataMap['facebook_url'] = facebookUrl;
      if (instagramUrl != null) formDataMap['instagram_url'] = instagramUrl;
      if (twitterUrl != null) formDataMap['twitter_url'] = twitterUrl;
      if (youtubeUrl != null) {
        formDataMap['youtube_url'] = youtubeUrl;
        await _appCacheService.saveSocialLinks(youtubeUrl: youtubeUrl);
      }
      if (gstNumber != null) {
        formDataMap['gst_number'] = gstNumber;
        formDataMap['gst_verification_status'] = 'pending';
      }

      if (image != null) {
        formDataMap['image'] = await MultipartFile.fromFile(
          image.path,
          filename: image.name,
          contentType: MediaType('image', image.path.split('.').last),
        );
      }

      final formData = FormData.fromMap(formDataMap);

      final response = await _apiRequest.put(
        '/companies/$companyId',
        data: formData,
      );

      final responseData = await response.getResponse();
      return responseData.fold(
        (failure) => Left(failure),
        (right) {
          var model = MyCompanyResponseModel.fromJson(right);
          if (youtubeUrl != null && (model.youtubeUrl == null || model.youtubeUrl!.isEmpty)) {
            model = model.copyWith(youtubeUrl: youtubeUrl);
          } else if (model.youtubeUrl != null && model.youtubeUrl!.isNotEmpty) {
            _appCacheService.saveSocialLinks(youtubeUrl: model.youtubeUrl);
          } else {
            final cachedYoutube = _appCacheService.getSocialLinks()['youtube_url'];
            if (cachedYoutube != null && cachedYoutube.isNotEmpty) {
              model = model.copyWith(youtubeUrl: cachedYoutube);
            }
          }
          return Right(model);
        },
      );
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }

  @override
  Future<List<String>> getCategories() async {
    // TODO: Implement API call to get categories
    await Future.delayed(const Duration(milliseconds: 500));
    return ['Apartment', 'Villa', 'House', 'Commercial', 'Land', 'Industrial'];
  }

  @override
  Future<Either<Failure, MyCompanyResponseModel>> getMyCompany() async {
    try {
      final response = await _apiRequest.get('/companies/me');
      final responseData = await response.getResponse();
      return responseData.fold(
        (failure) => Left(failure),
        (right) {
          var model = MyCompanyResponseModel.fromJson(right);
          if (model.youtubeUrl != null && model.youtubeUrl!.isNotEmpty) {
            _appCacheService.saveSocialLinks(youtubeUrl: model.youtubeUrl);
          } else {
            final cachedYoutube = _appCacheService.getSocialLinks()['youtube_url'];
            if (cachedYoutube != null && cachedYoutube.isNotEmpty) {
              model = model.copyWith(youtubeUrl: cachedYoutube);
            }
          }
          return Right(model);
        },
      );
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MyCompanyResponseModel>>> getUserCompany(
    String userId,
  ) async {
    try {
      final response = await _apiRequest.get(
        '/companies/users/$userId?skip=0&limit=1',
      );
      final responseData = await response.getResponse();
      return responseData.fold((failure) => Left(failure), (right) {
        if (right is List) {
          final companies = right
              .map(
                (e) {
                  var model = MyCompanyResponseModel.fromJson(e as Map<String, dynamic>);
                  if (model.youtubeUrl != null && model.youtubeUrl!.isNotEmpty) {
                    _appCacheService.saveSocialLinks(youtubeUrl: model.youtubeUrl);
                  } else {
                    final cachedYoutube = _appCacheService.getSocialLinks()['youtube_url'];
                    if (cachedYoutube != null && cachedYoutube.isNotEmpty) {
                      model = model.copyWith(youtubeUrl: cachedYoutube);
                    }
                  }
                  return model;
                },
              )
              .toList();
          return Right(companies);
        } else if (right is Map<String, dynamic>) {
          var model = MyCompanyResponseModel.fromJson(right);
          if (model.youtubeUrl != null && model.youtubeUrl!.isNotEmpty) {
            _appCacheService.saveSocialLinks(youtubeUrl: model.youtubeUrl);
          } else {
            final cachedYoutube = _appCacheService.getSocialLinks()['youtube_url'];
            if (cachedYoutube != null && cachedYoutube.isNotEmpty) {
              model = model.copyWith(youtubeUrl: cachedYoutube);
            }
          }
          return Right([model]);
        } else {
          return const Right([]);
        }
      });
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> deleteCompany({
    required String companyId,
  }) async {
    try {
      final response = await _apiRequest.delete('/companies/$companyId');
      final responseData = await response.getResponse();
      return responseData.fold(
        (failure) => Left(failure),
        (right) => Right(right),
      );
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getCompanyReviews(
    String companyId,
  ) async {
    try {
      final response = await _apiRequest.get('/v1/companies/$companyId/reviews');
      final responseData = await response.getResponse();
      return responseData.fold(
        (failure) async {
          try {
            final fallbackResponse =
                await _apiRequest.get('/companies/$companyId/reviews');
            final fallbackData = await fallbackResponse.getResponse();
            return fallbackData.fold(
              (f) => const Right({
                'reviews': <CompanyReviewModel>[],
                'average_rating': 0.0,
                'total_reviews': 0,
              }),
              (right) => _parseCompanyReviewsResponse(right),
            );
          } catch (_) {
            return const Right({
              'reviews': <CompanyReviewModel>[],
              'average_rating': 0.0,
              'total_reviews': 0,
            });
          }
        },
        (right) => _parseCompanyReviewsResponse(right),
      );
    } catch (e) {
      return const Right({
        'reviews': <CompanyReviewModel>[],
        'average_rating': 0.0,
        'total_reviews': 0,
      });
    }
  }

  Either<Failure, Map<String, dynamic>> _parseCompanyReviewsResponse(
    dynamic right,
  ) {
    try {
      double avgRating = 0.0;
      int totalReviews = 0;
      dynamic reviewsData = [];
      CompanyReviewModel? myReview;

      if (right is Map<String, dynamic>) {
        final Map<String, dynamic> dataMap =
            (right.containsKey('data') && right['data'] is Map)
                ? right['data'] as Map<String, dynamic>
                : right;

        final rawAvg = dataMap['average_rating'] ?? dataMap['avg_rating'];
        if (rawAvg is num) {
          avgRating = rawAvg.toDouble();
        } else if (rawAvg is String) {
          avgRating = double.tryParse(rawAvg) ?? 0.0;
        }

        final rawTotal = dataMap['total_reviews'] ?? dataMap['total'];
        if (rawTotal is num) {
          totalReviews = rawTotal.toInt();
        } else if (rawTotal is String) {
          totalReviews = int.tryParse(rawTotal) ?? 0;
        }

        if (dataMap.containsKey('reviews')) {
          reviewsData = dataMap['reviews'];
        } else if (right.containsKey('reviews')) {
          reviewsData = right['reviews'];
        }

        if (dataMap.containsKey('my_review') &&
            dataMap['my_review'] != null) {
          myReview = CompanyReviewModel.fromJson(
            dataMap['my_review'] as Map<String, dynamic>,
          );
        } else if (right.containsKey('my_review') &&
            right['my_review'] != null) {
          myReview = CompanyReviewModel.fromJson(
            right['my_review'] as Map<String, dynamic>,
          );
        }
      } else if (right is List) {
        reviewsData = right;
      }

      final list = (reviewsData is List)
          ? reviewsData
              .map(
                (e) => CompanyReviewModel.fromJson(e as Map<String, dynamic>),
              )
              .toList()
          : <CompanyReviewModel>[];

      if (totalReviews <= 0) {
        totalReviews = list.length;
      }

      if (avgRating <= 0 && list.isNotEmpty) {
        double sum = 0;
        for (var r in list) {
          sum += (r.rating ?? 0).toDouble();
        }
        avgRating = sum / list.length;
      }

      return Right({
        'reviews': list,
        'average_rating': avgRating,
        'total_reviews': totalReviews,
        'my_review': myReview,
      });
    } catch (_) {
      return const Right({
        'reviews': <CompanyReviewModel>[],
        'average_rating': 0.0,
        'total_reviews': 0,
        'my_review': null,
      });
    }
  }

  @override
  Future<Either<Failure, CompanyReviewModel>> submitCompanyReview({
    required String companyId,
    required int rating,
    required String reviewText,
  }) async {
    try {
      final response = await _apiRequest.post(
        '/companies/$companyId/reviews',
        data: {
          'rating': rating,
          'review_text': reviewText,
        },
      );
      final responseData = await response.getResponse();
      return responseData.fold((failure) => Left(failure), (right) {
        dynamic reviewMap = right;
        if (right is Map<String, dynamic> && right.containsKey('data')) {
          reviewMap = right['data'];
        }
        return Right(
          CompanyReviewModel.fromJson(reviewMap as Map<String, dynamic>),
        );
      });
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteCompanyReview({
    required String companyId,
    required String reviewId,
  }) async {
    try {
      final response = await _apiRequest.delete(
        '/companies/$companyId/reviews/$reviewId',
      );
      final responseData = await response.getResponse();
      return responseData.fold(
        (failure) => Left(failure),
        (right) => const Right(true),
      );
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }
}
