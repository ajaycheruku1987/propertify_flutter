import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:propertify/core/api_request/api_request.dart';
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
    XFile? image,
    String? gstNumber,
  });

  Future<List<String>> getCategories();

  Future<Either<Failure, MyCompanyResponseModel>> getMyCompany();
  Future<Either<Failure, List<MyCompanyResponseModel>>> getUserCompany(
    String userId,
  );
  Future<Either<Failure, dynamic>> deleteCompany({required String companyId});
  Future<Either<Failure, List<CompanyReviewModel>>> getCompanyReviews(
    String companyId,
  );
  Future<Either<Failure, CompanyReviewModel>> submitCompanyReview({
    required String companyId,
    required int rating,
    required String reviewText,
  });
}

class CompanyRepositoryImpl implements CompanyRepository {
  final ApiRequest _apiRequest = serviceLocator<ApiRequest>();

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
        final createCompanyResponse = CreateCompanyResponse.fromJson(right);

        // Social auto-posting (Facebook/Instagram) moved to the backend.
        // serviceLocator<MetaService>().autoPostToSocials(
        //   title: "New Company Registered: $companyName",
        //   description: aboutCompany ?? "A new company has joined Propertify!",
        //   imageUrl: createCompanyResponse.imageUrl, // Assuming this is the public URL
        // );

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
        (right) => Right(MyCompanyResponseModel.fromJson(right)),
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
        (right) => Right(MyCompanyResponseModel.fromJson(right)),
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
                (e) =>
                    MyCompanyResponseModel.fromJson(e as Map<String, dynamic>),
              )
              .toList();
          return Right(companies);
        } else if (right is Map<String, dynamic>) {
          // If it's a single object, wrap it in a list
          return Right([MyCompanyResponseModel.fromJson(right)]);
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
  Future<Either<Failure, List<CompanyReviewModel>>> getCompanyReviews(
    String companyId,
  ) async {
    try {
      final response = await _apiRequest.get('/companies/$companyId/reviews');
      final responseData = await response.getResponse();
      return responseData.fold((failure) => Left(failure), (right) {
        if (right is Map<String, dynamic> && right.containsKey('reviews')) {
          final list = (right['reviews'] as List)
              .map((e) => CompanyReviewModel.fromJson(e as Map<String, dynamic>))
              .toList();
          return Right(list);
        } else if (right is List) {
          final list = right
              .map((e) => CompanyReviewModel.fromJson(e as Map<String, dynamic>))
              .toList();
          return Right(list);
        }
        return const Right([]);
      });
    } catch (e) {
      return Left(ApiFailure(e.toString()));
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
      return responseData.fold(
        (failure) => Left(failure),
        (right) => Right(
          CompanyReviewModel.fromJson(right as Map<String, dynamic>),
        ),
      );
    } catch (e) {
      return Left(ApiFailure(e.toString()));
    }
  }
}
