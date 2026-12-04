// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ServicesResponseModel _$ServicesResponseModelFromJson(
    Map<String, dynamic> json) {
  return _ServicesResponseModel.fromJson(json);
}

/// @nodoc
mixin _$ServicesResponseModel {
  @JsonKey(name: "agent_name")
  String? get agentName => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: "phone_number")
  String? get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  String? get address => throw _privateConstructorUsedError;
  @JsonKey(name: "city")
  String? get city => throw _privateConstructorUsedError;
  @JsonKey(name: "state")
  String? get state => throw _privateConstructorUsedError;
  @JsonKey(name: "pincode")
  String? get pincode => throw _privateConstructorUsedError;
  @JsonKey(name: "latitude")
  String? get latitude => throw _privateConstructorUsedError;
  @JsonKey(name: "longitude")
  String? get longitude => throw _privateConstructorUsedError;
  @JsonKey(name: "social_facebook")
  String? get socialFacebook => throw _privateConstructorUsedError;
  @JsonKey(name: "social_instagram")
  String? get socialInstagram => throw _privateConstructorUsedError;
  @JsonKey(name: "social_linkedin")
  String? get socialLinkedin => throw _privateConstructorUsedError;
  @JsonKey(name: "image_urls")
  List<String>? get imageUrls => throw _privateConstructorUsedError;
  @JsonKey(name: "id")
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "category")
  List<String>? get category => throw _privateConstructorUsedError;
  @JsonKey(name: "is_verified")
  bool? get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: "rating")
  String? get rating => throw _privateConstructorUsedError;
  @JsonKey(name: "rating_count")
  int? get ratingCount => throw _privateConstructorUsedError;
  @JsonKey(name: "is_promoted")
  bool? get isPromoted => throw _privateConstructorUsedError;
  @JsonKey(name: "promoted_at")
  String? get promotedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "promoted_until")
  String? get promotedUntil => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "aadhar_card_image_url")
  String? get aadharCardImageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "aadhar_verification_status")
  String? get aadharVerificationStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "owner")
  Owner? get owner => throw _privateConstructorUsedError;
  @JsonKey(name: "my_review")
  MyReview? get myReview => throw _privateConstructorUsedError;
  @JsonKey(name: "call_count")
  int? get callCount => throw _privateConstructorUsedError;
  @JsonKey(name: "whatsapp_count")
  int? get whatsappCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ServicesResponseModelCopyWith<ServicesResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServicesResponseModelCopyWith<$Res> {
  factory $ServicesResponseModelCopyWith(ServicesResponseModel value,
          $Res Function(ServicesResponseModel) then) =
      _$ServicesResponseModelCopyWithImpl<$Res, ServicesResponseModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "agent_name") String? agentName,
      @JsonKey(name: "description") String? description,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone_number") String? phoneNumber,
      @JsonKey(name: "address") String? address,
      @JsonKey(name: "city") String? city,
      @JsonKey(name: "state") String? state,
      @JsonKey(name: "pincode") String? pincode,
      @JsonKey(name: "latitude") String? latitude,
      @JsonKey(name: "longitude") String? longitude,
      @JsonKey(name: "social_facebook") String? socialFacebook,
      @JsonKey(name: "social_instagram") String? socialInstagram,
      @JsonKey(name: "social_linkedin") String? socialLinkedin,
      @JsonKey(name: "image_urls") List<String>? imageUrls,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "user_id") String? userId,
      @JsonKey(name: "category") List<String>? category,
      @JsonKey(name: "is_verified") bool? isVerified,
      @JsonKey(name: "rating") String? rating,
      @JsonKey(name: "rating_count") int? ratingCount,
      @JsonKey(name: "is_promoted") bool? isPromoted,
      @JsonKey(name: "promoted_at") String? promotedAt,
      @JsonKey(name: "promoted_until") String? promotedUntil,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "aadhar_card_image_url") String? aadharCardImageUrl,
      @JsonKey(name: "aadhar_verification_status")
      String? aadharVerificationStatus,
      @JsonKey(name: "owner") Owner? owner,
      @JsonKey(name: "my_review") MyReview? myReview,
      @JsonKey(name: "call_count") int? callCount,
      @JsonKey(name: "whatsapp_count") int? whatsappCount});

  $OwnerCopyWith<$Res>? get owner;
  $MyReviewCopyWith<$Res>? get myReview;
}

/// @nodoc
class _$ServicesResponseModelCopyWithImpl<$Res,
        $Val extends ServicesResponseModel>
    implements $ServicesResponseModelCopyWith<$Res> {
  _$ServicesResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agentName = freezed,
    Object? description = freezed,
    Object? email = freezed,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? pincode = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? socialFacebook = freezed,
    Object? socialInstagram = freezed,
    Object? socialLinkedin = freezed,
    Object? imageUrls = freezed,
    Object? id = freezed,
    Object? userId = freezed,
    Object? category = freezed,
    Object? isVerified = freezed,
    Object? rating = freezed,
    Object? ratingCount = freezed,
    Object? isPromoted = freezed,
    Object? promotedAt = freezed,
    Object? promotedUntil = freezed,
    Object? createdAt = freezed,
    Object? aadharCardImageUrl = freezed,
    Object? aadharVerificationStatus = freezed,
    Object? owner = freezed,
    Object? myReview = freezed,
    Object? callCount = freezed,
    Object? whatsappCount = freezed,
  }) {
    return _then(_value.copyWith(
      agentName: freezed == agentName
          ? _value.agentName
          : agentName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      pincode: freezed == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
      socialFacebook: freezed == socialFacebook
          ? _value.socialFacebook
          : socialFacebook // ignore: cast_nullable_to_non_nullable
              as String?,
      socialInstagram: freezed == socialInstagram
          ? _value.socialInstagram
          : socialInstagram // ignore: cast_nullable_to_non_nullable
              as String?,
      socialLinkedin: freezed == socialLinkedin
          ? _value.socialLinkedin
          : socialLinkedin // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrls: freezed == imageUrls
          ? _value.imageUrls
          : imageUrls // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as String?,
      ratingCount: freezed == ratingCount
          ? _value.ratingCount
          : ratingCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isPromoted: freezed == isPromoted
          ? _value.isPromoted
          : isPromoted // ignore: cast_nullable_to_non_nullable
              as bool?,
      promotedAt: freezed == promotedAt
          ? _value.promotedAt
          : promotedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      promotedUntil: freezed == promotedUntil
          ? _value.promotedUntil
          : promotedUntil // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      aadharCardImageUrl: freezed == aadharCardImageUrl
          ? _value.aadharCardImageUrl
          : aadharCardImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      aadharVerificationStatus: freezed == aadharVerificationStatus
          ? _value.aadharVerificationStatus
          : aadharVerificationStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      owner: freezed == owner
          ? _value.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as Owner?,
      myReview: freezed == myReview
          ? _value.myReview
          : myReview // ignore: cast_nullable_to_non_nullable
              as MyReview?,
      callCount: freezed == callCount
          ? _value.callCount
          : callCount // ignore: cast_nullable_to_non_nullable
              as int?,
      whatsappCount: freezed == whatsappCount
          ? _value.whatsappCount
          : whatsappCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OwnerCopyWith<$Res>? get owner {
    if (_value.owner == null) {
      return null;
    }

    return $OwnerCopyWith<$Res>(_value.owner!, (value) {
      return _then(_value.copyWith(owner: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $MyReviewCopyWith<$Res>? get myReview {
    if (_value.myReview == null) {
      return null;
    }

    return $MyReviewCopyWith<$Res>(_value.myReview!, (value) {
      return _then(_value.copyWith(myReview: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ServicesResponseModelImplCopyWith<$Res>
    implements $ServicesResponseModelCopyWith<$Res> {
  factory _$$ServicesResponseModelImplCopyWith(
          _$ServicesResponseModelImpl value,
          $Res Function(_$ServicesResponseModelImpl) then) =
      __$$ServicesResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "agent_name") String? agentName,
      @JsonKey(name: "description") String? description,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone_number") String? phoneNumber,
      @JsonKey(name: "address") String? address,
      @JsonKey(name: "city") String? city,
      @JsonKey(name: "state") String? state,
      @JsonKey(name: "pincode") String? pincode,
      @JsonKey(name: "latitude") String? latitude,
      @JsonKey(name: "longitude") String? longitude,
      @JsonKey(name: "social_facebook") String? socialFacebook,
      @JsonKey(name: "social_instagram") String? socialInstagram,
      @JsonKey(name: "social_linkedin") String? socialLinkedin,
      @JsonKey(name: "image_urls") List<String>? imageUrls,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "user_id") String? userId,
      @JsonKey(name: "category") List<String>? category,
      @JsonKey(name: "is_verified") bool? isVerified,
      @JsonKey(name: "rating") String? rating,
      @JsonKey(name: "rating_count") int? ratingCount,
      @JsonKey(name: "is_promoted") bool? isPromoted,
      @JsonKey(name: "promoted_at") String? promotedAt,
      @JsonKey(name: "promoted_until") String? promotedUntil,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "aadhar_card_image_url") String? aadharCardImageUrl,
      @JsonKey(name: "aadhar_verification_status")
      String? aadharVerificationStatus,
      @JsonKey(name: "owner") Owner? owner,
      @JsonKey(name: "my_review") MyReview? myReview,
      @JsonKey(name: "call_count") int? callCount,
      @JsonKey(name: "whatsapp_count") int? whatsappCount});

  @override
  $OwnerCopyWith<$Res>? get owner;
  @override
  $MyReviewCopyWith<$Res>? get myReview;
}

/// @nodoc
class __$$ServicesResponseModelImplCopyWithImpl<$Res>
    extends _$ServicesResponseModelCopyWithImpl<$Res,
        _$ServicesResponseModelImpl>
    implements _$$ServicesResponseModelImplCopyWith<$Res> {
  __$$ServicesResponseModelImplCopyWithImpl(_$ServicesResponseModelImpl _value,
      $Res Function(_$ServicesResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agentName = freezed,
    Object? description = freezed,
    Object? email = freezed,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? pincode = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? socialFacebook = freezed,
    Object? socialInstagram = freezed,
    Object? socialLinkedin = freezed,
    Object? imageUrls = freezed,
    Object? id = freezed,
    Object? userId = freezed,
    Object? category = freezed,
    Object? isVerified = freezed,
    Object? rating = freezed,
    Object? ratingCount = freezed,
    Object? isPromoted = freezed,
    Object? promotedAt = freezed,
    Object? promotedUntil = freezed,
    Object? createdAt = freezed,
    Object? aadharCardImageUrl = freezed,
    Object? aadharVerificationStatus = freezed,
    Object? owner = freezed,
    Object? myReview = freezed,
    Object? callCount = freezed,
    Object? whatsappCount = freezed,
  }) {
    return _then(_$ServicesResponseModelImpl(
      agentName: freezed == agentName
          ? _value.agentName
          : agentName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      pincode: freezed == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
      socialFacebook: freezed == socialFacebook
          ? _value.socialFacebook
          : socialFacebook // ignore: cast_nullable_to_non_nullable
              as String?,
      socialInstagram: freezed == socialInstagram
          ? _value.socialInstagram
          : socialInstagram // ignore: cast_nullable_to_non_nullable
              as String?,
      socialLinkedin: freezed == socialLinkedin
          ? _value.socialLinkedin
          : socialLinkedin // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrls: freezed == imageUrls
          ? _value._imageUrls
          : imageUrls // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value._category
          : category // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as String?,
      ratingCount: freezed == ratingCount
          ? _value.ratingCount
          : ratingCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isPromoted: freezed == isPromoted
          ? _value.isPromoted
          : isPromoted // ignore: cast_nullable_to_non_nullable
              as bool?,
      promotedAt: freezed == promotedAt
          ? _value.promotedAt
          : promotedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      promotedUntil: freezed == promotedUntil
          ? _value.promotedUntil
          : promotedUntil // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      aadharCardImageUrl: freezed == aadharCardImageUrl
          ? _value.aadharCardImageUrl
          : aadharCardImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      aadharVerificationStatus: freezed == aadharVerificationStatus
          ? _value.aadharVerificationStatus
          : aadharVerificationStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      owner: freezed == owner
          ? _value.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as Owner?,
      myReview: freezed == myReview
          ? _value.myReview
          : myReview // ignore: cast_nullable_to_non_nullable
              as MyReview?,
      callCount: freezed == callCount
          ? _value.callCount
          : callCount // ignore: cast_nullable_to_non_nullable
              as int?,
      whatsappCount: freezed == whatsappCount
          ? _value.whatsappCount
          : whatsappCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ServicesResponseModelImpl extends _ServicesResponseModel {
  const _$ServicesResponseModelImpl(
      {@JsonKey(name: "agent_name") this.agentName,
      @JsonKey(name: "description") this.description,
      @JsonKey(name: "email") this.email,
      @JsonKey(name: "phone_number") this.phoneNumber,
      @JsonKey(name: "address") this.address,
      @JsonKey(name: "city") this.city,
      @JsonKey(name: "state") this.state,
      @JsonKey(name: "pincode") this.pincode,
      @JsonKey(name: "latitude") this.latitude,
      @JsonKey(name: "longitude") this.longitude,
      @JsonKey(name: "social_facebook") this.socialFacebook,
      @JsonKey(name: "social_instagram") this.socialInstagram,
      @JsonKey(name: "social_linkedin") this.socialLinkedin,
      @JsonKey(name: "image_urls") final List<String>? imageUrls,
      @JsonKey(name: "id") this.id,
      @JsonKey(name: "user_id") this.userId,
      @JsonKey(name: "category") final List<String>? category,
      @JsonKey(name: "is_verified") this.isVerified,
      @JsonKey(name: "rating") this.rating,
      @JsonKey(name: "rating_count") this.ratingCount,
      @JsonKey(name: "is_promoted") this.isPromoted,
      @JsonKey(name: "promoted_at") this.promotedAt,
      @JsonKey(name: "promoted_until") this.promotedUntil,
      @JsonKey(name: "created_at") this.createdAt,
      @JsonKey(name: "aadhar_card_image_url") this.aadharCardImageUrl,
      @JsonKey(name: "aadhar_verification_status")
      this.aadharVerificationStatus,
      @JsonKey(name: "owner") this.owner,
      @JsonKey(name: "my_review") this.myReview,
      @JsonKey(name: "call_count") this.callCount,
      @JsonKey(name: "whatsapp_count") this.whatsappCount})
      : _imageUrls = imageUrls,
        _category = category,
        super._();

  factory _$ServicesResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServicesResponseModelImplFromJson(json);

  @override
  @JsonKey(name: "agent_name")
  final String? agentName;
  @override
  @JsonKey(name: "description")
  final String? description;
  @override
  @JsonKey(name: "email")
  final String? email;
  @override
  @JsonKey(name: "phone_number")
  final String? phoneNumber;
  @override
  @JsonKey(name: "address")
  final String? address;
  @override
  @JsonKey(name: "city")
  final String? city;
  @override
  @JsonKey(name: "state")
  final String? state;
  @override
  @JsonKey(name: "pincode")
  final String? pincode;
  @override
  @JsonKey(name: "latitude")
  final String? latitude;
  @override
  @JsonKey(name: "longitude")
  final String? longitude;
  @override
  @JsonKey(name: "social_facebook")
  final String? socialFacebook;
  @override
  @JsonKey(name: "social_instagram")
  final String? socialInstagram;
  @override
  @JsonKey(name: "social_linkedin")
  final String? socialLinkedin;
  final List<String>? _imageUrls;
  @override
  @JsonKey(name: "image_urls")
  List<String>? get imageUrls {
    final value = _imageUrls;
    if (value == null) return null;
    if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "user_id")
  final String? userId;
  final List<String>? _category;
  @override
  @JsonKey(name: "category")
  List<String>? get category {
    final value = _category;
    if (value == null) return null;
    if (_category is EqualUnmodifiableListView) return _category;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "is_verified")
  final bool? isVerified;
  @override
  @JsonKey(name: "rating")
  final String? rating;
  @override
  @JsonKey(name: "rating_count")
  final int? ratingCount;
  @override
  @JsonKey(name: "is_promoted")
  final bool? isPromoted;
  @override
  @JsonKey(name: "promoted_at")
  final String? promotedAt;
  @override
  @JsonKey(name: "promoted_until")
  final String? promotedUntil;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "aadhar_card_image_url")
  final String? aadharCardImageUrl;
  @override
  @JsonKey(name: "aadhar_verification_status")
  final String? aadharVerificationStatus;
  @override
  @JsonKey(name: "owner")
  final Owner? owner;
  @override
  @JsonKey(name: "my_review")
  final MyReview? myReview;
  @override
  @JsonKey(name: "call_count")
  final int? callCount;
  @override
  @JsonKey(name: "whatsapp_count")
  final int? whatsappCount;

  @override
  String toString() {
    return 'ServicesResponseModel(agentName: $agentName, description: $description, email: $email, phoneNumber: $phoneNumber, address: $address, city: $city, state: $state, pincode: $pincode, latitude: $latitude, longitude: $longitude, socialFacebook: $socialFacebook, socialInstagram: $socialInstagram, socialLinkedin: $socialLinkedin, imageUrls: $imageUrls, id: $id, userId: $userId, category: $category, isVerified: $isVerified, rating: $rating, ratingCount: $ratingCount, isPromoted: $isPromoted, promotedAt: $promotedAt, promotedUntil: $promotedUntil, createdAt: $createdAt, aadharCardImageUrl: $aadharCardImageUrl, aadharVerificationStatus: $aadharVerificationStatus, owner: $owner, myReview: $myReview, callCount: $callCount, whatsappCount: $whatsappCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServicesResponseModelImpl &&
            (identical(other.agentName, agentName) ||
                other.agentName == agentName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.socialFacebook, socialFacebook) ||
                other.socialFacebook == socialFacebook) &&
            (identical(other.socialInstagram, socialInstagram) ||
                other.socialInstagram == socialInstagram) &&
            (identical(other.socialLinkedin, socialLinkedin) ||
                other.socialLinkedin == socialLinkedin) &&
            const DeepCollectionEquality()
                .equals(other._imageUrls, _imageUrls) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality().equals(other._category, _category) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.ratingCount, ratingCount) ||
                other.ratingCount == ratingCount) &&
            (identical(other.isPromoted, isPromoted) ||
                other.isPromoted == isPromoted) &&
            (identical(other.promotedAt, promotedAt) ||
                other.promotedAt == promotedAt) &&
            (identical(other.promotedUntil, promotedUntil) ||
                other.promotedUntil == promotedUntil) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.aadharCardImageUrl, aadharCardImageUrl) ||
                other.aadharCardImageUrl == aadharCardImageUrl) &&
            (identical(
                    other.aadharVerificationStatus, aadharVerificationStatus) ||
                other.aadharVerificationStatus == aadharVerificationStatus) &&
            (identical(other.owner, owner) || other.owner == owner) &&
            (identical(other.myReview, myReview) ||
                other.myReview == myReview) &&
            (identical(other.callCount, callCount) ||
                other.callCount == callCount) &&
            (identical(other.whatsappCount, whatsappCount) ||
                other.whatsappCount == whatsappCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        agentName,
        description,
        email,
        phoneNumber,
        address,
        city,
        state,
        pincode,
        latitude,
        longitude,
        socialFacebook,
        socialInstagram,
        socialLinkedin,
        const DeepCollectionEquality().hash(_imageUrls),
        id,
        userId,
        const DeepCollectionEquality().hash(_category),
        isVerified,
        rating,
        ratingCount,
        isPromoted,
        promotedAt,
        promotedUntil,
        createdAt,
        aadharCardImageUrl,
        aadharVerificationStatus,
        owner,
        myReview,
        callCount,
        whatsappCount
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServicesResponseModelImplCopyWith<_$ServicesResponseModelImpl>
      get copyWith => __$$ServicesResponseModelImplCopyWithImpl<
          _$ServicesResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ServicesResponseModelImplToJson(
      this,
    );
  }
}

abstract class _ServicesResponseModel extends ServicesResponseModel {
  const factory _ServicesResponseModel(
      {@JsonKey(name: "agent_name") final String? agentName,
      @JsonKey(name: "description") final String? description,
      @JsonKey(name: "email") final String? email,
      @JsonKey(name: "phone_number") final String? phoneNumber,
      @JsonKey(name: "address") final String? address,
      @JsonKey(name: "city") final String? city,
      @JsonKey(name: "state") final String? state,
      @JsonKey(name: "pincode") final String? pincode,
      @JsonKey(name: "latitude") final String? latitude,
      @JsonKey(name: "longitude") final String? longitude,
      @JsonKey(name: "social_facebook") final String? socialFacebook,
      @JsonKey(name: "social_instagram") final String? socialInstagram,
      @JsonKey(name: "social_linkedin") final String? socialLinkedin,
      @JsonKey(name: "image_urls") final List<String>? imageUrls,
      @JsonKey(name: "id") final String? id,
      @JsonKey(name: "user_id") final String? userId,
      @JsonKey(name: "category") final List<String>? category,
      @JsonKey(name: "is_verified") final bool? isVerified,
      @JsonKey(name: "rating") final String? rating,
      @JsonKey(name: "rating_count") final int? ratingCount,
      @JsonKey(name: "is_promoted") final bool? isPromoted,
      @JsonKey(name: "promoted_at") final String? promotedAt,
      @JsonKey(name: "promoted_until") final String? promotedUntil,
      @JsonKey(name: "created_at") final String? createdAt,
      @JsonKey(name: "aadhar_card_image_url") final String? aadharCardImageUrl,
      @JsonKey(name: "aadhar_verification_status")
      final String? aadharVerificationStatus,
      @JsonKey(name: "owner") final Owner? owner,
      @JsonKey(name: "my_review") final MyReview? myReview,
      @JsonKey(name: "call_count") final int? callCount,
      @JsonKey(name: "whatsapp_count")
      final int? whatsappCount}) = _$ServicesResponseModelImpl;
  const _ServicesResponseModel._() : super._();

  factory _ServicesResponseModel.fromJson(Map<String, dynamic> json) =
      _$ServicesResponseModelImpl.fromJson;

  @override
  @JsonKey(name: "agent_name")
  String? get agentName;
  @override
  @JsonKey(name: "description")
  String? get description;
  @override
  @JsonKey(name: "email")
  String? get email;
  @override
  @JsonKey(name: "phone_number")
  String? get phoneNumber;
  @override
  @JsonKey(name: "address")
  String? get address;
  @override
  @JsonKey(name: "city")
  String? get city;
  @override
  @JsonKey(name: "state")
  String? get state;
  @override
  @JsonKey(name: "pincode")
  String? get pincode;
  @override
  @JsonKey(name: "latitude")
  String? get latitude;
  @override
  @JsonKey(name: "longitude")
  String? get longitude;
  @override
  @JsonKey(name: "social_facebook")
  String? get socialFacebook;
  @override
  @JsonKey(name: "social_instagram")
  String? get socialInstagram;
  @override
  @JsonKey(name: "social_linkedin")
  String? get socialLinkedin;
  @override
  @JsonKey(name: "image_urls")
  List<String>? get imageUrls;
  @override
  @JsonKey(name: "id")
  String? get id;
  @override
  @JsonKey(name: "user_id")
  String? get userId;
  @override
  @JsonKey(name: "category")
  List<String>? get category;
  @override
  @JsonKey(name: "is_verified")
  bool? get isVerified;
  @override
  @JsonKey(name: "rating")
  String? get rating;
  @override
  @JsonKey(name: "rating_count")
  int? get ratingCount;
  @override
  @JsonKey(name: "is_promoted")
  bool? get isPromoted;
  @override
  @JsonKey(name: "promoted_at")
  String? get promotedAt;
  @override
  @JsonKey(name: "promoted_until")
  String? get promotedUntil;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "aadhar_card_image_url")
  String? get aadharCardImageUrl;
  @override
  @JsonKey(name: "aadhar_verification_status")
  String? get aadharVerificationStatus;
  @override
  @JsonKey(name: "owner")
  Owner? get owner;
  @override
  @JsonKey(name: "my_review")
  MyReview? get myReview;
  @override
  @JsonKey(name: "call_count")
  int? get callCount;
  @override
  @JsonKey(name: "whatsapp_count")
  int? get whatsappCount;
  @override
  @JsonKey(ignore: true)
  _$$ServicesResponseModelImplCopyWith<_$ServicesResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MyReview _$MyReviewFromJson(Map<String, dynamic> json) {
  return _MyReview.fromJson(json);
}

/// @nodoc
mixin _$MyReview {
  @JsonKey(name: "rating")
  int? get rating => throw _privateConstructorUsedError;
  @JsonKey(name: "review")
  String? get review => throw _privateConstructorUsedError;
  @JsonKey(name: "id")
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "service_id")
  String? get serviceId => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MyReviewCopyWith<MyReview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyReviewCopyWith<$Res> {
  factory $MyReviewCopyWith(MyReview value, $Res Function(MyReview) then) =
      _$MyReviewCopyWithImpl<$Res, MyReview>;
  @useResult
  $Res call(
      {@JsonKey(name: "rating") int? rating,
      @JsonKey(name: "review") String? review,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "service_id") String? serviceId,
      @JsonKey(name: "user_id") String? userId,
      @JsonKey(name: "created_at") String? createdAt});
}

/// @nodoc
class _$MyReviewCopyWithImpl<$Res, $Val extends MyReview>
    implements $MyReviewCopyWith<$Res> {
  _$MyReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rating = freezed,
    Object? review = freezed,
    Object? id = freezed,
    Object? serviceId = freezed,
    Object? userId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int?,
      review: freezed == review
          ? _value.review
          : review // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MyReviewImplCopyWith<$Res>
    implements $MyReviewCopyWith<$Res> {
  factory _$$MyReviewImplCopyWith(
          _$MyReviewImpl value, $Res Function(_$MyReviewImpl) then) =
      __$$MyReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "rating") int? rating,
      @JsonKey(name: "review") String? review,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "service_id") String? serviceId,
      @JsonKey(name: "user_id") String? userId,
      @JsonKey(name: "created_at") String? createdAt});
}

/// @nodoc
class __$$MyReviewImplCopyWithImpl<$Res>
    extends _$MyReviewCopyWithImpl<$Res, _$MyReviewImpl>
    implements _$$MyReviewImplCopyWith<$Res> {
  __$$MyReviewImplCopyWithImpl(
      _$MyReviewImpl _value, $Res Function(_$MyReviewImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rating = freezed,
    Object? review = freezed,
    Object? id = freezed,
    Object? serviceId = freezed,
    Object? userId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$MyReviewImpl(
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int?,
      review: freezed == review
          ? _value.review
          : review // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MyReviewImpl implements _MyReview {
  const _$MyReviewImpl(
      {@JsonKey(name: "rating") this.rating,
      @JsonKey(name: "review") this.review,
      @JsonKey(name: "id") this.id,
      @JsonKey(name: "service_id") this.serviceId,
      @JsonKey(name: "user_id") this.userId,
      @JsonKey(name: "created_at") this.createdAt});

  factory _$MyReviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$MyReviewImplFromJson(json);

  @override
  @JsonKey(name: "rating")
  final int? rating;
  @override
  @JsonKey(name: "review")
  final String? review;
  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "service_id")
  final String? serviceId;
  @override
  @JsonKey(name: "user_id")
  final String? userId;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;

  @override
  String toString() {
    return 'MyReview(rating: $rating, review: $review, id: $id, serviceId: $serviceId, userId: $userId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MyReviewImpl &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.review, review) || other.review == review) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, rating, review, id, serviceId, userId, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MyReviewImplCopyWith<_$MyReviewImpl> get copyWith =>
      __$$MyReviewImplCopyWithImpl<_$MyReviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MyReviewImplToJson(
      this,
    );
  }
}

abstract class _MyReview implements MyReview {
  const factory _MyReview(
      {@JsonKey(name: "rating") final int? rating,
      @JsonKey(name: "review") final String? review,
      @JsonKey(name: "id") final String? id,
      @JsonKey(name: "service_id") final String? serviceId,
      @JsonKey(name: "user_id") final String? userId,
      @JsonKey(name: "created_at") final String? createdAt}) = _$MyReviewImpl;

  factory _MyReview.fromJson(Map<String, dynamic> json) =
      _$MyReviewImpl.fromJson;

  @override
  @JsonKey(name: "rating")
  int? get rating;
  @override
  @JsonKey(name: "review")
  String? get review;
  @override
  @JsonKey(name: "id")
  String? get id;
  @override
  @JsonKey(name: "service_id")
  String? get serviceId;
  @override
  @JsonKey(name: "user_id")
  String? get userId;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$MyReviewImplCopyWith<_$MyReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Owner _$OwnerFromJson(Map<String, dynamic> json) {
  return _Owner.fromJson(json);
}

/// @nodoc
mixin _$Owner {
  @JsonKey(name: "id")
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "first_name")
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: "last_name")
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: "phone_number")
  String? get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "date_of_birth")
  String? get dateOfBirth => throw _privateConstructorUsedError;
  @JsonKey(name: "username")
  String? get username => throw _privateConstructorUsedError;
  @JsonKey(name: "profilepic")
  String? get profilepic => throw _privateConstructorUsedError;
  @JsonKey(name: "member_since")
  String? get memberSince => throw _privateConstructorUsedError;
  @JsonKey(name: "posts_count")
  int? get postsCount => throw _privateConstructorUsedError;
  @JsonKey(name: "average_rating", fromJson: _toDouble)
  double? get averageRating => throw _privateConstructorUsedError;
  @JsonKey(name: "total_reviews")
  int? get totalReviews => throw _privateConstructorUsedError;
  @JsonKey(name: "call_count")
  int? get callCount => throw _privateConstructorUsedError;
  @JsonKey(name: "whatsapp_count")
  int? get whatsappCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OwnerCopyWith<Owner> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OwnerCopyWith<$Res> {
  factory $OwnerCopyWith(Owner value, $Res Function(Owner) then) =
      _$OwnerCopyWithImpl<$Res, Owner>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "first_name") String? firstName,
      @JsonKey(name: "last_name") String? lastName,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone_number") String? phoneNumber,
      @JsonKey(name: "date_of_birth") String? dateOfBirth,
      @JsonKey(name: "username") String? username,
      @JsonKey(name: "profilepic") String? profilepic,
      @JsonKey(name: "member_since") String? memberSince,
      @JsonKey(name: "posts_count") int? postsCount,
      @JsonKey(name: "average_rating", fromJson: _toDouble)
      double? averageRating,
      @JsonKey(name: "total_reviews") int? totalReviews,
      @JsonKey(name: "call_count") int? callCount,
      @JsonKey(name: "whatsapp_count") int? whatsappCount});
}

/// @nodoc
class _$OwnerCopyWithImpl<$Res, $Val extends Owner>
    implements $OwnerCopyWith<$Res> {
  _$OwnerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? phoneNumber = freezed,
    Object? dateOfBirth = freezed,
    Object? username = freezed,
    Object? profilepic = freezed,
    Object? memberSince = freezed,
    Object? postsCount = freezed,
    Object? averageRating = freezed,
    Object? totalReviews = freezed,
    Object? callCount = freezed,
    Object? whatsappCount = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      profilepic: freezed == profilepic
          ? _value.profilepic
          : profilepic // ignore: cast_nullable_to_non_nullable
              as String?,
      memberSince: freezed == memberSince
          ? _value.memberSince
          : memberSince // ignore: cast_nullable_to_non_nullable
              as String?,
      postsCount: freezed == postsCount
          ? _value.postsCount
          : postsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      averageRating: freezed == averageRating
          ? _value.averageRating
          : averageRating // ignore: cast_nullable_to_non_nullable
              as double?,
      totalReviews: freezed == totalReviews
          ? _value.totalReviews
          : totalReviews // ignore: cast_nullable_to_non_nullable
              as int?,
      callCount: freezed == callCount
          ? _value.callCount
          : callCount // ignore: cast_nullable_to_non_nullable
              as int?,
      whatsappCount: freezed == whatsappCount
          ? _value.whatsappCount
          : whatsappCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OwnerImplCopyWith<$Res> implements $OwnerCopyWith<$Res> {
  factory _$$OwnerImplCopyWith(
          _$OwnerImpl value, $Res Function(_$OwnerImpl) then) =
      __$$OwnerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "first_name") String? firstName,
      @JsonKey(name: "last_name") String? lastName,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone_number") String? phoneNumber,
      @JsonKey(name: "date_of_birth") String? dateOfBirth,
      @JsonKey(name: "username") String? username,
      @JsonKey(name: "profilepic") String? profilepic,
      @JsonKey(name: "member_since") String? memberSince,
      @JsonKey(name: "posts_count") int? postsCount,
      @JsonKey(name: "average_rating", fromJson: _toDouble)
      double? averageRating,
      @JsonKey(name: "total_reviews") int? totalReviews,
      @JsonKey(name: "call_count") int? callCount,
      @JsonKey(name: "whatsapp_count") int? whatsappCount});
}

/// @nodoc
class __$$OwnerImplCopyWithImpl<$Res>
    extends _$OwnerCopyWithImpl<$Res, _$OwnerImpl>
    implements _$$OwnerImplCopyWith<$Res> {
  __$$OwnerImplCopyWithImpl(
      _$OwnerImpl _value, $Res Function(_$OwnerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? phoneNumber = freezed,
    Object? dateOfBirth = freezed,
    Object? username = freezed,
    Object? profilepic = freezed,
    Object? memberSince = freezed,
    Object? postsCount = freezed,
    Object? averageRating = freezed,
    Object? totalReviews = freezed,
    Object? callCount = freezed,
    Object? whatsappCount = freezed,
  }) {
    return _then(_$OwnerImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      profilepic: freezed == profilepic
          ? _value.profilepic
          : profilepic // ignore: cast_nullable_to_non_nullable
              as String?,
      memberSince: freezed == memberSince
          ? _value.memberSince
          : memberSince // ignore: cast_nullable_to_non_nullable
              as String?,
      postsCount: freezed == postsCount
          ? _value.postsCount
          : postsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      averageRating: freezed == averageRating
          ? _value.averageRating
          : averageRating // ignore: cast_nullable_to_non_nullable
              as double?,
      totalReviews: freezed == totalReviews
          ? _value.totalReviews
          : totalReviews // ignore: cast_nullable_to_non_nullable
              as int?,
      callCount: freezed == callCount
          ? _value.callCount
          : callCount // ignore: cast_nullable_to_non_nullable
              as int?,
      whatsappCount: freezed == whatsappCount
          ? _value.whatsappCount
          : whatsappCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OwnerImpl implements _Owner {
  const _$OwnerImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "first_name") this.firstName,
      @JsonKey(name: "last_name") this.lastName,
      @JsonKey(name: "email") this.email,
      @JsonKey(name: "phone_number") this.phoneNumber,
      @JsonKey(name: "date_of_birth") this.dateOfBirth,
      @JsonKey(name: "username") this.username,
      @JsonKey(name: "profilepic") this.profilepic,
      @JsonKey(name: "member_since") this.memberSince,
      @JsonKey(name: "posts_count") this.postsCount,
      @JsonKey(name: "average_rating", fromJson: _toDouble) this.averageRating,
      @JsonKey(name: "total_reviews") this.totalReviews,
      @JsonKey(name: "call_count") this.callCount,
      @JsonKey(name: "whatsapp_count") this.whatsappCount});

  factory _$OwnerImpl.fromJson(Map<String, dynamic> json) =>
      _$$OwnerImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "first_name")
  final String? firstName;
  @override
  @JsonKey(name: "last_name")
  final String? lastName;
  @override
  @JsonKey(name: "email")
  final String? email;
  @override
  @JsonKey(name: "phone_number")
  final String? phoneNumber;
  @override
  @JsonKey(name: "date_of_birth")
  final String? dateOfBirth;
  @override
  @JsonKey(name: "username")
  final String? username;
  @override
  @JsonKey(name: "profilepic")
  final String? profilepic;
  @override
  @JsonKey(name: "member_since")
  final String? memberSince;
  @override
  @JsonKey(name: "posts_count")
  final int? postsCount;
  @override
  @JsonKey(name: "average_rating", fromJson: _toDouble)
  final double? averageRating;
  @override
  @JsonKey(name: "total_reviews")
  final int? totalReviews;
  @override
  @JsonKey(name: "call_count")
  final int? callCount;
  @override
  @JsonKey(name: "whatsapp_count")
  final int? whatsappCount;

  @override
  String toString() {
    return 'Owner(id: $id, firstName: $firstName, lastName: $lastName, email: $email, phoneNumber: $phoneNumber, dateOfBirth: $dateOfBirth, username: $username, profilepic: $profilepic, memberSince: $memberSince, postsCount: $postsCount, averageRating: $averageRating, totalReviews: $totalReviews, callCount: $callCount, whatsappCount: $whatsappCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OwnerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.profilepic, profilepic) ||
                other.profilepic == profilepic) &&
            (identical(other.memberSince, memberSince) ||
                other.memberSince == memberSince) &&
            (identical(other.postsCount, postsCount) ||
                other.postsCount == postsCount) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.totalReviews, totalReviews) ||
                other.totalReviews == totalReviews) &&
            (identical(other.callCount, callCount) ||
                other.callCount == callCount) &&
            (identical(other.whatsappCount, whatsappCount) ||
                other.whatsappCount == whatsappCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      firstName,
      lastName,
      email,
      phoneNumber,
      dateOfBirth,
      username,
      profilepic,
      memberSince,
      postsCount,
      averageRating,
      totalReviews,
      callCount,
      whatsappCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OwnerImplCopyWith<_$OwnerImpl> get copyWith =>
      __$$OwnerImplCopyWithImpl<_$OwnerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OwnerImplToJson(
      this,
    );
  }
}

abstract class _Owner implements Owner {
  const factory _Owner(
      {@JsonKey(name: "id") final String? id,
      @JsonKey(name: "first_name") final String? firstName,
      @JsonKey(name: "last_name") final String? lastName,
      @JsonKey(name: "email") final String? email,
      @JsonKey(name: "phone_number") final String? phoneNumber,
      @JsonKey(name: "date_of_birth") final String? dateOfBirth,
      @JsonKey(name: "username") final String? username,
      @JsonKey(name: "profilepic") final String? profilepic,
      @JsonKey(name: "member_since") final String? memberSince,
      @JsonKey(name: "posts_count") final int? postsCount,
      @JsonKey(name: "average_rating", fromJson: _toDouble)
      final double? averageRating,
      @JsonKey(name: "total_reviews") final int? totalReviews,
      @JsonKey(name: "call_count") final int? callCount,
      @JsonKey(name: "whatsapp_count") final int? whatsappCount}) = _$OwnerImpl;

  factory _Owner.fromJson(Map<String, dynamic> json) = _$OwnerImpl.fromJson;

  @override
  @JsonKey(name: "id")
  String? get id;
  @override
  @JsonKey(name: "first_name")
  String? get firstName;
  @override
  @JsonKey(name: "last_name")
  String? get lastName;
  @override
  @JsonKey(name: "email")
  String? get email;
  @override
  @JsonKey(name: "phone_number")
  String? get phoneNumber;
  @override
  @JsonKey(name: "date_of_birth")
  String? get dateOfBirth;
  @override
  @JsonKey(name: "username")
  String? get username;
  @override
  @JsonKey(name: "profilepic")
  String? get profilepic;
  @override
  @JsonKey(name: "member_since")
  String? get memberSince;
  @override
  @JsonKey(name: "posts_count")
  int? get postsCount;
  @override
  @JsonKey(name: "average_rating", fromJson: _toDouble)
  double? get averageRating;
  @override
  @JsonKey(name: "total_reviews")
  int? get totalReviews;
  @override
  @JsonKey(name: "call_count")
  int? get callCount;
  @override
  @JsonKey(name: "whatsapp_count")
  int? get whatsappCount;
  @override
  @JsonKey(ignore: true)
  _$$OwnerImplCopyWith<_$OwnerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
