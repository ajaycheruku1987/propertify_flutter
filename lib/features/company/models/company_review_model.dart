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
    final user = json['user'] as Map<String, dynamic>?;
    final firstName = user?['first_name'] as String? ?? '';
    final lastName = user?['last_name'] as String? ?? '';
    final fullName = '$firstName $lastName'.trim();
    final userName = fullName.isNotEmpty
        ? fullName
        : (user?['username'] as String? ??
            json['user_name'] as String? ??
            'Anonymous');
    final userAvatar =
        user?['profilepic'] as String? ?? json['user_avatar'] as String?;

    return CompanyReviewModel(
      id: json['id'] as String?,
      companyId: json['company_id'] as String?,
      userId: json['user_id'] as String?,
      userName: userName,
      userAvatar: userAvatar,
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
