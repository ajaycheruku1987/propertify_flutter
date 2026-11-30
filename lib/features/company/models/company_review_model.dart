class CompanyReviewModel {
  final String? id;
  final String? companyId;
  final String? userId;
  final String? userName;
  final String? userAvatar;
  final int? rating;
  final String? reviewText;
  final String? createdAt;

  CompanyReviewModel({
    this.id,
    this.companyId,
    this.userId,
    this.userName,
    this.userAvatar,
    this.rating,
    this.reviewText,
    this.createdAt,
  });

  factory CompanyReviewModel.fromJson(Map<String, dynamic> json) {
    return CompanyReviewModel(
      id: json['id'] as String?,
      companyId: json['company_id'] as String?,
      userId: json['user_id'] as String?,
      userName: json['user_name'] as String?,
      userAvatar: json['user_avatar'] as String?,
      rating: json['rating'] as int?,
      reviewText: json['review_text'] as String?,
      createdAt: json['created_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'user_id': userId,
      'user_name': userName,
      'user_avatar': userAvatar,
      'rating': rating,
      'review_text': reviewText,
      'created_at': createdAt,
    };
  }
}
