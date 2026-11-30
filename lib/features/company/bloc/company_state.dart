part of 'company_bloc.dart';

@Freezed()
class CompanyState with _$CompanyState {
  const factory CompanyState({
    @Default('') String companyName,
    @Default('') String selectedCategory,
    @Default('') String aboutCompany,
    @Default('Facebook') String selectedSocialMediaPlatform,
    @Default('') String websiteUrl,
    @Default('') String facebookUrl,
    @Default('') String instagramUrl,
    @Default('') String twitterUrl,
    @Default('') String youtubeUrl,
    @Default('') String address,
    @Default('') String city,
    @Default('') String state,
    @Default('') String gstNumber,
    XFile? selectedImage,
    double? latitude,
    double? longitude,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(false) bool isValid,
    @Default(false) bool isSuccess,
    CreateCompanyResponse? createCompanyResponse,
    MyCompanyResponseModel? myCompany,
    MyCompanyResponseModel? userCompany,
    @Default([]) List<CompanyReviewModel> companyReviews,
    @Default(false) bool reviewsLoading,
    @Default(0.0) double companyAverageRating,
    @Default(0) int companyTotalReviews,
    CompanyReviewModel? myReview,
  }) = _CompanyState;
}
