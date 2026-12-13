// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PartnerAvailabilityInfo _$PartnerAvailabilityInfoFromJson(
  Map<String, dynamic> json,
) {
  return _PartnerAvailabilityInfo.fromJson(json);
}

/// @nodoc
mixin _$PartnerAvailabilityInfo {
  bool get isOnline => throw _privateConstructorUsedError;
  bool get isBusy => throw _privateConstructorUsedError;
  String? get currentBookingId => throw _privateConstructorUsedError;
  String? get lastHeartbeatAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerAvailabilityInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerAvailabilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerAvailabilityInfoCopyWith<PartnerAvailabilityInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerAvailabilityInfoCopyWith<$Res> {
  factory $PartnerAvailabilityInfoCopyWith(
    PartnerAvailabilityInfo value,
    $Res Function(PartnerAvailabilityInfo) then,
  ) = _$PartnerAvailabilityInfoCopyWithImpl<$Res, PartnerAvailabilityInfo>;
  @useResult
  $Res call({
    bool isOnline,
    bool isBusy,
    String? currentBookingId,
    String? lastHeartbeatAt,
  });
}

/// @nodoc
class _$PartnerAvailabilityInfoCopyWithImpl<
  $Res,
  $Val extends PartnerAvailabilityInfo
>
    implements $PartnerAvailabilityInfoCopyWith<$Res> {
  _$PartnerAvailabilityInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerAvailabilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentBookingId = freezed,
    Object? lastHeartbeatAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            isOnline: null == isOnline
                ? _value.isOnline
                : isOnline // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBusy: null == isBusy
                ? _value.isBusy
                : isBusy // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentBookingId: freezed == currentBookingId
                ? _value.currentBookingId
                : currentBookingId // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastHeartbeatAt: freezed == lastHeartbeatAt
                ? _value.lastHeartbeatAt
                : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartnerAvailabilityInfoImplCopyWith<$Res>
    implements $PartnerAvailabilityInfoCopyWith<$Res> {
  factory _$$PartnerAvailabilityInfoImplCopyWith(
    _$PartnerAvailabilityInfoImpl value,
    $Res Function(_$PartnerAvailabilityInfoImpl) then,
  ) = __$$PartnerAvailabilityInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isOnline,
    bool isBusy,
    String? currentBookingId,
    String? lastHeartbeatAt,
  });
}

/// @nodoc
class __$$PartnerAvailabilityInfoImplCopyWithImpl<$Res>
    extends
        _$PartnerAvailabilityInfoCopyWithImpl<
          $Res,
          _$PartnerAvailabilityInfoImpl
        >
    implements _$$PartnerAvailabilityInfoImplCopyWith<$Res> {
  __$$PartnerAvailabilityInfoImplCopyWithImpl(
    _$PartnerAvailabilityInfoImpl _value,
    $Res Function(_$PartnerAvailabilityInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerAvailabilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentBookingId = freezed,
    Object? lastHeartbeatAt = freezed,
  }) {
    return _then(
      _$PartnerAvailabilityInfoImpl(
        isOnline: null == isOnline
            ? _value.isOnline
            : isOnline // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBusy: null == isBusy
            ? _value.isBusy
            : isBusy // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentBookingId: freezed == currentBookingId
            ? _value.currentBookingId
            : currentBookingId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastHeartbeatAt: freezed == lastHeartbeatAt
            ? _value.lastHeartbeatAt
            : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerAvailabilityInfoImpl implements _PartnerAvailabilityInfo {
  const _$PartnerAvailabilityInfoImpl({
    this.isOnline = false,
    this.isBusy = false,
    this.currentBookingId,
    this.lastHeartbeatAt,
  });

  factory _$PartnerAvailabilityInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerAvailabilityInfoImplFromJson(json);

  @override
  @JsonKey()
  final bool isOnline;
  @override
  @JsonKey()
  final bool isBusy;
  @override
  final String? currentBookingId;
  @override
  final String? lastHeartbeatAt;

  @override
  String toString() {
    return 'PartnerAvailabilityInfo(isOnline: $isOnline, isBusy: $isBusy, currentBookingId: $currentBookingId, lastHeartbeatAt: $lastHeartbeatAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerAvailabilityInfoImpl &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.isBusy, isBusy) || other.isBusy == isBusy) &&
            (identical(other.currentBookingId, currentBookingId) ||
                other.currentBookingId == currentBookingId) &&
            (identical(other.lastHeartbeatAt, lastHeartbeatAt) ||
                other.lastHeartbeatAt == lastHeartbeatAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isOnline,
    isBusy,
    currentBookingId,
    lastHeartbeatAt,
  );

  /// Create a copy of PartnerAvailabilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerAvailabilityInfoImplCopyWith<_$PartnerAvailabilityInfoImpl>
  get copyWith =>
      __$$PartnerAvailabilityInfoImplCopyWithImpl<
        _$PartnerAvailabilityInfoImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerAvailabilityInfoImplToJson(this);
  }
}

abstract class _PartnerAvailabilityInfo implements PartnerAvailabilityInfo {
  const factory _PartnerAvailabilityInfo({
    final bool isOnline,
    final bool isBusy,
    final String? currentBookingId,
    final String? lastHeartbeatAt,
  }) = _$PartnerAvailabilityInfoImpl;

  factory _PartnerAvailabilityInfo.fromJson(Map<String, dynamic> json) =
      _$PartnerAvailabilityInfoImpl.fromJson;

  @override
  bool get isOnline;
  @override
  bool get isBusy;
  @override
  String? get currentBookingId;
  @override
  String? get lastHeartbeatAt;

  /// Create a copy of PartnerAvailabilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerAvailabilityInfoImplCopyWith<_$PartnerAvailabilityInfoImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PartnerProfileModel _$PartnerProfileModelFromJson(Map<String, dynamic> json) {
  return _PartnerProfileModel.fromJson(json);
}

/// @nodoc
mixin _$PartnerProfileModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get profileType => throw _privateConstructorUsedError;
  String get legalName => throw _privateConstructorUsedError;
  String? get businessName => throw _privateConstructorUsedError;
  String? get businessDescription => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;
  String get approvalStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get reviewedBy => throw _privateConstructorUsedError;
  String? get reviewedAt => throw _privateConstructorUsedError;
  int get documentsCount => throw _privateConstructorUsedError;
  int get skillsCount => throw _privateConstructorUsedError;
  int get serviceAreasCount => throw _privateConstructorUsedError;
  PartnerAvailabilityInfo? get availability =>
      throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerProfileModelCopyWith<PartnerProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerProfileModelCopyWith<$Res> {
  factory $PartnerProfileModelCopyWith(
    PartnerProfileModel value,
    $Res Function(PartnerProfileModel) then,
  ) = _$PartnerProfileModelCopyWithImpl<$Res, PartnerProfileModel>;
  @useResult
  $Res call({
    String id,
    String userId,
    String profileType,
    String legalName,
    String? businessName,
    String? businessDescription,
    int experienceYears,
    String approvalStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    int documentsCount,
    int skillsCount,
    int serviceAreasCount,
    PartnerAvailabilityInfo? availability,
    String? createdAt,
    String? updatedAt,
  });

  $PartnerAvailabilityInfoCopyWith<$Res>? get availability;
}

/// @nodoc
class _$PartnerProfileModelCopyWithImpl<$Res, $Val extends PartnerProfileModel>
    implements $PartnerProfileModelCopyWith<$Res> {
  _$PartnerProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? profileType = null,
    Object? legalName = null,
    Object? businessName = freezed,
    Object? businessDescription = freezed,
    Object? experienceYears = null,
    Object? approvalStatus = null,
    Object? rejectionReason = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? documentsCount = null,
    Object? skillsCount = null,
    Object? serviceAreasCount = null,
    Object? availability = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            profileType: null == profileType
                ? _value.profileType
                : profileType // ignore: cast_nullable_to_non_nullable
                      as String,
            legalName: null == legalName
                ? _value.legalName
                : legalName // ignore: cast_nullable_to_non_nullable
                      as String,
            businessName: freezed == businessName
                ? _value.businessName
                : businessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            businessDescription: freezed == businessDescription
                ? _value.businessDescription
                : businessDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            experienceYears: null == experienceYears
                ? _value.experienceYears
                : experienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            approvalStatus: null == approvalStatus
                ? _value.approvalStatus
                : approvalStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            reviewedBy: freezed == reviewedBy
                ? _value.reviewedBy
                : reviewedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            reviewedAt: freezed == reviewedAt
                ? _value.reviewedAt
                : reviewedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            documentsCount: null == documentsCount
                ? _value.documentsCount
                : documentsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            skillsCount: null == skillsCount
                ? _value.skillsCount
                : skillsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            serviceAreasCount: null == serviceAreasCount
                ? _value.serviceAreasCount
                : serviceAreasCount // ignore: cast_nullable_to_non_nullable
                      as int,
            availability: freezed == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as PartnerAvailabilityInfo?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PartnerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PartnerAvailabilityInfoCopyWith<$Res>? get availability {
    if (_value.availability == null) {
      return null;
    }

    return $PartnerAvailabilityInfoCopyWith<$Res>(_value.availability!, (
      value,
    ) {
      return _then(_value.copyWith(availability: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PartnerProfileModelImplCopyWith<$Res>
    implements $PartnerProfileModelCopyWith<$Res> {
  factory _$$PartnerProfileModelImplCopyWith(
    _$PartnerProfileModelImpl value,
    $Res Function(_$PartnerProfileModelImpl) then,
  ) = __$$PartnerProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String profileType,
    String legalName,
    String? businessName,
    String? businessDescription,
    int experienceYears,
    String approvalStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    int documentsCount,
    int skillsCount,
    int serviceAreasCount,
    PartnerAvailabilityInfo? availability,
    String? createdAt,
    String? updatedAt,
  });

  @override
  $PartnerAvailabilityInfoCopyWith<$Res>? get availability;
}

/// @nodoc
class __$$PartnerProfileModelImplCopyWithImpl<$Res>
    extends _$PartnerProfileModelCopyWithImpl<$Res, _$PartnerProfileModelImpl>
    implements _$$PartnerProfileModelImplCopyWith<$Res> {
  __$$PartnerProfileModelImplCopyWithImpl(
    _$PartnerProfileModelImpl _value,
    $Res Function(_$PartnerProfileModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? profileType = null,
    Object? legalName = null,
    Object? businessName = freezed,
    Object? businessDescription = freezed,
    Object? experienceYears = null,
    Object? approvalStatus = null,
    Object? rejectionReason = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? documentsCount = null,
    Object? skillsCount = null,
    Object? serviceAreasCount = null,
    Object? availability = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PartnerProfileModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        profileType: null == profileType
            ? _value.profileType
            : profileType // ignore: cast_nullable_to_non_nullable
                  as String,
        legalName: null == legalName
            ? _value.legalName
            : legalName // ignore: cast_nullable_to_non_nullable
                  as String,
        businessName: freezed == businessName
            ? _value.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        businessDescription: freezed == businessDescription
            ? _value.businessDescription
            : businessDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        experienceYears: null == experienceYears
            ? _value.experienceYears
            : experienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        approvalStatus: null == approvalStatus
            ? _value.approvalStatus
            : approvalStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedBy: freezed == reviewedBy
            ? _value.reviewedBy
            : reviewedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedAt: freezed == reviewedAt
            ? _value.reviewedAt
            : reviewedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        documentsCount: null == documentsCount
            ? _value.documentsCount
            : documentsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        skillsCount: null == skillsCount
            ? _value.skillsCount
            : skillsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        serviceAreasCount: null == serviceAreasCount
            ? _value.serviceAreasCount
            : serviceAreasCount // ignore: cast_nullable_to_non_nullable
                  as int,
        availability: freezed == availability
            ? _value.availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as PartnerAvailabilityInfo?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerProfileModelImpl implements _PartnerProfileModel {
  const _$PartnerProfileModelImpl({
    required this.id,
    required this.userId,
    this.profileType = 'INDIVIDUAL',
    required this.legalName,
    this.businessName,
    this.businessDescription,
    this.experienceYears = 0,
    this.approvalStatus = 'PENDING',
    this.rejectionReason,
    this.reviewedBy,
    this.reviewedAt,
    this.documentsCount = 0,
    this.skillsCount = 0,
    this.serviceAreasCount = 0,
    this.availability,
    this.createdAt,
    this.updatedAt,
  });

  factory _$PartnerProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerProfileModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  @JsonKey()
  final String profileType;
  @override
  final String legalName;
  @override
  final String? businessName;
  @override
  final String? businessDescription;
  @override
  @JsonKey()
  final int experienceYears;
  @override
  @JsonKey()
  final String approvalStatus;
  @override
  final String? rejectionReason;
  @override
  final String? reviewedBy;
  @override
  final String? reviewedAt;
  @override
  @JsonKey()
  final int documentsCount;
  @override
  @JsonKey()
  final int skillsCount;
  @override
  @JsonKey()
  final int serviceAreasCount;
  @override
  final PartnerAvailabilityInfo? availability;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'PartnerProfileModel(id: $id, userId: $userId, profileType: $profileType, legalName: $legalName, businessName: $businessName, businessDescription: $businessDescription, experienceYears: $experienceYears, approvalStatus: $approvalStatus, rejectionReason: $rejectionReason, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, documentsCount: $documentsCount, skillsCount: $skillsCount, serviceAreasCount: $serviceAreasCount, availability: $availability, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerProfileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.profileType, profileType) ||
                other.profileType == profileType) &&
            (identical(other.legalName, legalName) ||
                other.legalName == legalName) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.businessDescription, businessDescription) ||
                other.businessDescription == businessDescription) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears) &&
            (identical(other.approvalStatus, approvalStatus) ||
                other.approvalStatus == approvalStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.reviewedBy, reviewedBy) ||
                other.reviewedBy == reviewedBy) &&
            (identical(other.reviewedAt, reviewedAt) ||
                other.reviewedAt == reviewedAt) &&
            (identical(other.documentsCount, documentsCount) ||
                other.documentsCount == documentsCount) &&
            (identical(other.skillsCount, skillsCount) ||
                other.skillsCount == skillsCount) &&
            (identical(other.serviceAreasCount, serviceAreasCount) ||
                other.serviceAreasCount == serviceAreasCount) &&
            (identical(other.availability, availability) ||
                other.availability == availability) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    profileType,
    legalName,
    businessName,
    businessDescription,
    experienceYears,
    approvalStatus,
    rejectionReason,
    reviewedBy,
    reviewedAt,
    documentsCount,
    skillsCount,
    serviceAreasCount,
    availability,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PartnerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerProfileModelImplCopyWith<_$PartnerProfileModelImpl> get copyWith =>
      __$$PartnerProfileModelImplCopyWithImpl<_$PartnerProfileModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerProfileModelImplToJson(this);
  }
}

abstract class _PartnerProfileModel implements PartnerProfileModel {
  const factory _PartnerProfileModel({
    required final String id,
    required final String userId,
    final String profileType,
    required final String legalName,
    final String? businessName,
    final String? businessDescription,
    final int experienceYears,
    final String approvalStatus,
    final String? rejectionReason,
    final String? reviewedBy,
    final String? reviewedAt,
    final int documentsCount,
    final int skillsCount,
    final int serviceAreasCount,
    final PartnerAvailabilityInfo? availability,
    final String? createdAt,
    final String? updatedAt,
  }) = _$PartnerProfileModelImpl;

  factory _PartnerProfileModel.fromJson(Map<String, dynamic> json) =
      _$PartnerProfileModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get profileType;
  @override
  String get legalName;
  @override
  String? get businessName;
  @override
  String? get businessDescription;
  @override
  int get experienceYears;
  @override
  String get approvalStatus;
  @override
  String? get rejectionReason;
  @override
  String? get reviewedBy;
  @override
  String? get reviewedAt;
  @override
  int get documentsCount;
  @override
  int get skillsCount;
  @override
  int get serviceAreasCount;
  @override
  PartnerAvailabilityInfo? get availability;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;

  /// Create a copy of PartnerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerProfileModelImplCopyWith<_$PartnerProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PartnerDocumentModel _$PartnerDocumentModelFromJson(Map<String, dynamic> json) {
  return _PartnerDocumentModel.fromJson(json);
}

/// @nodoc
mixin _$PartnerDocumentModel {
  String get id => throw _privateConstructorUsedError;
  String? get partnerId => throw _privateConstructorUsedError;
  String get documentType => throw _privateConstructorUsedError;
  String? get documentStorageKey => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get reviewedBy => throw _privateConstructorUsedError;
  String? get reviewedAt => throw _privateConstructorUsedError;
  String get uploadedAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerDocumentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerDocumentModelCopyWith<PartnerDocumentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerDocumentModelCopyWith<$Res> {
  factory $PartnerDocumentModelCopyWith(
    PartnerDocumentModel value,
    $Res Function(PartnerDocumentModel) then,
  ) = _$PartnerDocumentModelCopyWithImpl<$Res, PartnerDocumentModel>;
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String documentType,
    String? documentStorageKey,
    String verificationStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    String uploadedAt,
  });
}

/// @nodoc
class _$PartnerDocumentModelCopyWithImpl<
  $Res,
  $Val extends PartnerDocumentModel
>
    implements $PartnerDocumentModelCopyWith<$Res> {
  _$PartnerDocumentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? documentType = null,
    Object? documentStorageKey = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? uploadedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: freezed == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            documentType: null == documentType
                ? _value.documentType
                : documentType // ignore: cast_nullable_to_non_nullable
                      as String,
            documentStorageKey: freezed == documentStorageKey
                ? _value.documentStorageKey
                : documentStorageKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            reviewedBy: freezed == reviewedBy
                ? _value.reviewedBy
                : reviewedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            reviewedAt: freezed == reviewedAt
                ? _value.reviewedAt
                : reviewedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            uploadedAt: null == uploadedAt
                ? _value.uploadedAt
                : uploadedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartnerDocumentModelImplCopyWith<$Res>
    implements $PartnerDocumentModelCopyWith<$Res> {
  factory _$$PartnerDocumentModelImplCopyWith(
    _$PartnerDocumentModelImpl value,
    $Res Function(_$PartnerDocumentModelImpl) then,
  ) = __$$PartnerDocumentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String documentType,
    String? documentStorageKey,
    String verificationStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    String uploadedAt,
  });
}

/// @nodoc
class __$$PartnerDocumentModelImplCopyWithImpl<$Res>
    extends _$PartnerDocumentModelCopyWithImpl<$Res, _$PartnerDocumentModelImpl>
    implements _$$PartnerDocumentModelImplCopyWith<$Res> {
  __$$PartnerDocumentModelImplCopyWithImpl(
    _$PartnerDocumentModelImpl _value,
    $Res Function(_$PartnerDocumentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? documentType = null,
    Object? documentStorageKey = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? uploadedAt = null,
  }) {
    return _then(
      _$PartnerDocumentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: freezed == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        documentType: null == documentType
            ? _value.documentType
            : documentType // ignore: cast_nullable_to_non_nullable
                  as String,
        documentStorageKey: freezed == documentStorageKey
            ? _value.documentStorageKey
            : documentStorageKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedBy: freezed == reviewedBy
            ? _value.reviewedBy
            : reviewedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedAt: freezed == reviewedAt
            ? _value.reviewedAt
            : reviewedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        uploadedAt: null == uploadedAt
            ? _value.uploadedAt
            : uploadedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerDocumentModelImpl implements _PartnerDocumentModel {
  const _$PartnerDocumentModelImpl({
    required this.id,
    this.partnerId,
    required this.documentType,
    this.documentStorageKey,
    this.verificationStatus = 'PENDING',
    this.rejectionReason,
    this.reviewedBy,
    this.reviewedAt,
    required this.uploadedAt,
  });

  factory _$PartnerDocumentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerDocumentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? partnerId;
  @override
  final String documentType;
  @override
  final String? documentStorageKey;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  final String? rejectionReason;
  @override
  final String? reviewedBy;
  @override
  final String? reviewedAt;
  @override
  final String uploadedAt;

  @override
  String toString() {
    return 'PartnerDocumentModel(id: $id, partnerId: $partnerId, documentType: $documentType, documentStorageKey: $documentStorageKey, verificationStatus: $verificationStatus, rejectionReason: $rejectionReason, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, uploadedAt: $uploadedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerDocumentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.documentType, documentType) ||
                other.documentType == documentType) &&
            (identical(other.documentStorageKey, documentStorageKey) ||
                other.documentStorageKey == documentStorageKey) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.reviewedBy, reviewedBy) ||
                other.reviewedBy == reviewedBy) &&
            (identical(other.reviewedAt, reviewedAt) ||
                other.reviewedAt == reviewedAt) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    documentType,
    documentStorageKey,
    verificationStatus,
    rejectionReason,
    reviewedBy,
    reviewedAt,
    uploadedAt,
  );

  /// Create a copy of PartnerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerDocumentModelImplCopyWith<_$PartnerDocumentModelImpl>
  get copyWith =>
      __$$PartnerDocumentModelImplCopyWithImpl<_$PartnerDocumentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerDocumentModelImplToJson(this);
  }
}

abstract class _PartnerDocumentModel implements PartnerDocumentModel {
  const factory _PartnerDocumentModel({
    required final String id,
    final String? partnerId,
    required final String documentType,
    final String? documentStorageKey,
    final String verificationStatus,
    final String? rejectionReason,
    final String? reviewedBy,
    final String? reviewedAt,
    required final String uploadedAt,
  }) = _$PartnerDocumentModelImpl;

  factory _PartnerDocumentModel.fromJson(Map<String, dynamic> json) =
      _$PartnerDocumentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get partnerId;
  @override
  String get documentType;
  @override
  String? get documentStorageKey;
  @override
  String get verificationStatus;
  @override
  String? get rejectionReason;
  @override
  String? get reviewedBy;
  @override
  String? get reviewedAt;
  @override
  String get uploadedAt;

  /// Create a copy of PartnerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerDocumentModelImplCopyWith<_$PartnerDocumentModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PartnerSkillModel _$PartnerSkillModelFromJson(Map<String, dynamic> json) {
  return _PartnerSkillModel.fromJson(json);
}

/// @nodoc
mixin _$PartnerSkillModel {
  String get id => throw _privateConstructorUsedError;
  String? get partnerId => throw _privateConstructorUsedError;
  String get serviceCategoryId => throw _privateConstructorUsedError;
  String? get categoryName => throw _privateConstructorUsedError;
  String? get categoryCode => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerSkillModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerSkillModelCopyWith<PartnerSkillModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerSkillModelCopyWith<$Res> {
  factory $PartnerSkillModelCopyWith(
    PartnerSkillModel value,
    $Res Function(PartnerSkillModel) then,
  ) = _$PartnerSkillModelCopyWithImpl<$Res, PartnerSkillModel>;
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String serviceCategoryId,
    String? categoryName,
    String? categoryCode,
    int experienceYears,
    String verificationStatus,
    bool isActive,
    String? createdAt,
  });
}

/// @nodoc
class _$PartnerSkillModelCopyWithImpl<$Res, $Val extends PartnerSkillModel>
    implements $PartnerSkillModelCopyWith<$Res> {
  _$PartnerSkillModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? serviceCategoryId = null,
    Object? categoryName = freezed,
    Object? categoryCode = freezed,
    Object? experienceYears = null,
    Object? verificationStatus = null,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: freezed == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            serviceCategoryId: null == serviceCategoryId
                ? _value.serviceCategoryId
                : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: freezed == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryCode: freezed == categoryCode
                ? _value.categoryCode
                : categoryCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            experienceYears: null == experienceYears
                ? _value.experienceYears
                : experienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartnerSkillModelImplCopyWith<$Res>
    implements $PartnerSkillModelCopyWith<$Res> {
  factory _$$PartnerSkillModelImplCopyWith(
    _$PartnerSkillModelImpl value,
    $Res Function(_$PartnerSkillModelImpl) then,
  ) = __$$PartnerSkillModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String serviceCategoryId,
    String? categoryName,
    String? categoryCode,
    int experienceYears,
    String verificationStatus,
    bool isActive,
    String? createdAt,
  });
}

/// @nodoc
class __$$PartnerSkillModelImplCopyWithImpl<$Res>
    extends _$PartnerSkillModelCopyWithImpl<$Res, _$PartnerSkillModelImpl>
    implements _$$PartnerSkillModelImplCopyWith<$Res> {
  __$$PartnerSkillModelImplCopyWithImpl(
    _$PartnerSkillModelImpl _value,
    $Res Function(_$PartnerSkillModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? serviceCategoryId = null,
    Object? categoryName = freezed,
    Object? categoryCode = freezed,
    Object? experienceYears = null,
    Object? verificationStatus = null,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$PartnerSkillModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: freezed == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        serviceCategoryId: null == serviceCategoryId
            ? _value.serviceCategoryId
            : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: freezed == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryCode: freezed == categoryCode
            ? _value.categoryCode
            : categoryCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        experienceYears: null == experienceYears
            ? _value.experienceYears
            : experienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerSkillModelImpl implements _PartnerSkillModel {
  const _$PartnerSkillModelImpl({
    required this.id,
    this.partnerId,
    required this.serviceCategoryId,
    this.categoryName,
    this.categoryCode,
    this.experienceYears = 0,
    this.verificationStatus = 'PENDING',
    this.isActive = true,
    this.createdAt,
  });

  factory _$PartnerSkillModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerSkillModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? partnerId;
  @override
  final String serviceCategoryId;
  @override
  final String? categoryName;
  @override
  final String? categoryCode;
  @override
  @JsonKey()
  final int experienceYears;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'PartnerSkillModel(id: $id, partnerId: $partnerId, serviceCategoryId: $serviceCategoryId, categoryName: $categoryName, categoryCode: $categoryCode, experienceYears: $experienceYears, verificationStatus: $verificationStatus, isActive: $isActive, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerSkillModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.serviceCategoryId, serviceCategoryId) ||
                other.serviceCategoryId == serviceCategoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.categoryCode, categoryCode) ||
                other.categoryCode == categoryCode) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    serviceCategoryId,
    categoryName,
    categoryCode,
    experienceYears,
    verificationStatus,
    isActive,
    createdAt,
  );

  /// Create a copy of PartnerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerSkillModelImplCopyWith<_$PartnerSkillModelImpl> get copyWith =>
      __$$PartnerSkillModelImplCopyWithImpl<_$PartnerSkillModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerSkillModelImplToJson(this);
  }
}

abstract class _PartnerSkillModel implements PartnerSkillModel {
  const factory _PartnerSkillModel({
    required final String id,
    final String? partnerId,
    required final String serviceCategoryId,
    final String? categoryName,
    final String? categoryCode,
    final int experienceYears,
    final String verificationStatus,
    final bool isActive,
    final String? createdAt,
  }) = _$PartnerSkillModelImpl;

  factory _PartnerSkillModel.fromJson(Map<String, dynamic> json) =
      _$PartnerSkillModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get partnerId;
  @override
  String get serviceCategoryId;
  @override
  String? get categoryName;
  @override
  String? get categoryCode;
  @override
  int get experienceYears;
  @override
  String get verificationStatus;
  @override
  bool get isActive;
  @override
  String? get createdAt;

  /// Create a copy of PartnerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerSkillModelImplCopyWith<_$PartnerSkillModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PartnerServiceAreaModel _$PartnerServiceAreaModelFromJson(
  Map<String, dynamic> json,
) {
  return _PartnerServiceAreaModel.fromJson(json);
}

/// @nodoc
mixin _$PartnerServiceAreaModel {
  String get id => throw _privateConstructorUsedError;
  String? get partnerId => throw _privateConstructorUsedError;
  String get cityId => throw _privateConstructorUsedError;
  String? get cityName => throw _privateConstructorUsedError;
  String? get areaId => throw _privateConstructorUsedError;
  String? get areaName => throw _privateConstructorUsedError;
  String get coverageType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get serviceRadiusKm => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerServiceAreaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerServiceAreaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerServiceAreaModelCopyWith<PartnerServiceAreaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerServiceAreaModelCopyWith<$Res> {
  factory $PartnerServiceAreaModelCopyWith(
    PartnerServiceAreaModel value,
    $Res Function(PartnerServiceAreaModel) then,
  ) = _$PartnerServiceAreaModelCopyWithImpl<$Res, PartnerServiceAreaModel>;
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String cityId,
    String? cityName,
    String? areaId,
    String? areaName,
    String coverageType,
    @JsonKey(fromJson: _toNullableDouble) double? serviceRadiusKm,
    bool isActive,
    String? createdAt,
  });
}

/// @nodoc
class _$PartnerServiceAreaModelCopyWithImpl<
  $Res,
  $Val extends PartnerServiceAreaModel
>
    implements $PartnerServiceAreaModelCopyWith<$Res> {
  _$PartnerServiceAreaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerServiceAreaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? cityId = null,
    Object? cityName = freezed,
    Object? areaId = freezed,
    Object? areaName = freezed,
    Object? coverageType = null,
    Object? serviceRadiusKm = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: freezed == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            cityId: null == cityId
                ? _value.cityId
                : cityId // ignore: cast_nullable_to_non_nullable
                      as String,
            cityName: freezed == cityName
                ? _value.cityName
                : cityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            areaId: freezed == areaId
                ? _value.areaId
                : areaId // ignore: cast_nullable_to_non_nullable
                      as String?,
            areaName: freezed == areaName
                ? _value.areaName
                : areaName // ignore: cast_nullable_to_non_nullable
                      as String?,
            coverageType: null == coverageType
                ? _value.coverageType
                : coverageType // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceRadiusKm: freezed == serviceRadiusKm
                ? _value.serviceRadiusKm
                : serviceRadiusKm // ignore: cast_nullable_to_non_nullable
                      as double?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartnerServiceAreaModelImplCopyWith<$Res>
    implements $PartnerServiceAreaModelCopyWith<$Res> {
  factory _$$PartnerServiceAreaModelImplCopyWith(
    _$PartnerServiceAreaModelImpl value,
    $Res Function(_$PartnerServiceAreaModelImpl) then,
  ) = __$$PartnerServiceAreaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? partnerId,
    String cityId,
    String? cityName,
    String? areaId,
    String? areaName,
    String coverageType,
    @JsonKey(fromJson: _toNullableDouble) double? serviceRadiusKm,
    bool isActive,
    String? createdAt,
  });
}

/// @nodoc
class __$$PartnerServiceAreaModelImplCopyWithImpl<$Res>
    extends
        _$PartnerServiceAreaModelCopyWithImpl<
          $Res,
          _$PartnerServiceAreaModelImpl
        >
    implements _$$PartnerServiceAreaModelImplCopyWith<$Res> {
  __$$PartnerServiceAreaModelImplCopyWithImpl(
    _$PartnerServiceAreaModelImpl _value,
    $Res Function(_$PartnerServiceAreaModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartnerServiceAreaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = freezed,
    Object? cityId = null,
    Object? cityName = freezed,
    Object? areaId = freezed,
    Object? areaName = freezed,
    Object? coverageType = null,
    Object? serviceRadiusKm = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$PartnerServiceAreaModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: freezed == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cityId: null == cityId
            ? _value.cityId
            : cityId // ignore: cast_nullable_to_non_nullable
                  as String,
        cityName: freezed == cityName
            ? _value.cityName
            : cityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        areaId: freezed == areaId
            ? _value.areaId
            : areaId // ignore: cast_nullable_to_non_nullable
                  as String?,
        areaName: freezed == areaName
            ? _value.areaName
            : areaName // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverageType: null == coverageType
            ? _value.coverageType
            : coverageType // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceRadiusKm: freezed == serviceRadiusKm
            ? _value.serviceRadiusKm
            : serviceRadiusKm // ignore: cast_nullable_to_non_nullable
                  as double?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnerServiceAreaModelImpl implements _PartnerServiceAreaModel {
  const _$PartnerServiceAreaModelImpl({
    required this.id,
    this.partnerId,
    required this.cityId,
    this.cityName,
    this.areaId,
    this.areaName,
    this.coverageType = 'CITY',
    @JsonKey(fromJson: _toNullableDouble) this.serviceRadiusKm,
    this.isActive = true,
    this.createdAt,
  });

  factory _$PartnerServiceAreaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerServiceAreaModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? partnerId;
  @override
  final String cityId;
  @override
  final String? cityName;
  @override
  final String? areaId;
  @override
  final String? areaName;
  @override
  @JsonKey()
  final String coverageType;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? serviceRadiusKm;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'PartnerServiceAreaModel(id: $id, partnerId: $partnerId, cityId: $cityId, cityName: $cityName, areaId: $areaId, areaName: $areaName, coverageType: $coverageType, serviceRadiusKm: $serviceRadiusKm, isActive: $isActive, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerServiceAreaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.cityName, cityName) ||
                other.cityName == cityName) &&
            (identical(other.areaId, areaId) || other.areaId == areaId) &&
            (identical(other.areaName, areaName) ||
                other.areaName == areaName) &&
            (identical(other.coverageType, coverageType) ||
                other.coverageType == coverageType) &&
            (identical(other.serviceRadiusKm, serviceRadiusKm) ||
                other.serviceRadiusKm == serviceRadiusKm) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    cityId,
    cityName,
    areaId,
    areaName,
    coverageType,
    serviceRadiusKm,
    isActive,
    createdAt,
  );

  /// Create a copy of PartnerServiceAreaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerServiceAreaModelImplCopyWith<_$PartnerServiceAreaModelImpl>
  get copyWith =>
      __$$PartnerServiceAreaModelImplCopyWithImpl<
        _$PartnerServiceAreaModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerServiceAreaModelImplToJson(this);
  }
}

abstract class _PartnerServiceAreaModel implements PartnerServiceAreaModel {
  const factory _PartnerServiceAreaModel({
    required final String id,
    final String? partnerId,
    required final String cityId,
    final String? cityName,
    final String? areaId,
    final String? areaName,
    final String coverageType,
    @JsonKey(fromJson: _toNullableDouble) final double? serviceRadiusKm,
    final bool isActive,
    final String? createdAt,
  }) = _$PartnerServiceAreaModelImpl;

  factory _PartnerServiceAreaModel.fromJson(Map<String, dynamic> json) =
      _$PartnerServiceAreaModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get partnerId;
  @override
  String get cityId;
  @override
  String? get cityName;
  @override
  String? get areaId;
  @override
  String? get areaName;
  @override
  String get coverageType;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get serviceRadiusKm;
  @override
  bool get isActive;
  @override
  String? get createdAt;

  /// Create a copy of PartnerServiceAreaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerServiceAreaModelImplCopyWith<_$PartnerServiceAreaModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VehicleOwnershipInfo _$VehicleOwnershipInfoFromJson(Map<String, dynamic> json) {
  return _VehicleOwnershipInfo.fromJson(json);
}

/// @nodoc
mixin _$VehicleOwnershipInfo {
  String get ownershipType => throw _privateConstructorUsedError;
  String? get ownerName => throw _privateConstructorUsedError;
  String get ownershipStatus => throw _privateConstructorUsedError;
  bool get isPrimary => throw _privateConstructorUsedError;
  String? get assignedAt => throw _privateConstructorUsedError;
  String? get unassignedAt => throw _privateConstructorUsedError;

  /// Serializes this VehicleOwnershipInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VehicleOwnershipInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VehicleOwnershipInfoCopyWith<VehicleOwnershipInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VehicleOwnershipInfoCopyWith<$Res> {
  factory $VehicleOwnershipInfoCopyWith(
    VehicleOwnershipInfo value,
    $Res Function(VehicleOwnershipInfo) then,
  ) = _$VehicleOwnershipInfoCopyWithImpl<$Res, VehicleOwnershipInfo>;
  @useResult
  $Res call({
    String ownershipType,
    String? ownerName,
    String ownershipStatus,
    bool isPrimary,
    String? assignedAt,
    String? unassignedAt,
  });
}

/// @nodoc
class _$VehicleOwnershipInfoCopyWithImpl<
  $Res,
  $Val extends VehicleOwnershipInfo
>
    implements $VehicleOwnershipInfoCopyWith<$Res> {
  _$VehicleOwnershipInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VehicleOwnershipInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ownershipType = null,
    Object? ownerName = freezed,
    Object? ownershipStatus = null,
    Object? isPrimary = null,
    Object? assignedAt = freezed,
    Object? unassignedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            ownershipType: null == ownershipType
                ? _value.ownershipType
                : ownershipType // ignore: cast_nullable_to_non_nullable
                      as String,
            ownerName: freezed == ownerName
                ? _value.ownerName
                : ownerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            ownershipStatus: null == ownershipStatus
                ? _value.ownershipStatus
                : ownershipStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            isPrimary: null == isPrimary
                ? _value.isPrimary
                : isPrimary // ignore: cast_nullable_to_non_nullable
                      as bool,
            assignedAt: freezed == assignedAt
                ? _value.assignedAt
                : assignedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            unassignedAt: freezed == unassignedAt
                ? _value.unassignedAt
                : unassignedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VehicleOwnershipInfoImplCopyWith<$Res>
    implements $VehicleOwnershipInfoCopyWith<$Res> {
  factory _$$VehicleOwnershipInfoImplCopyWith(
    _$VehicleOwnershipInfoImpl value,
    $Res Function(_$VehicleOwnershipInfoImpl) then,
  ) = __$$VehicleOwnershipInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ownershipType,
    String? ownerName,
    String ownershipStatus,
    bool isPrimary,
    String? assignedAt,
    String? unassignedAt,
  });
}

/// @nodoc
class __$$VehicleOwnershipInfoImplCopyWithImpl<$Res>
    extends _$VehicleOwnershipInfoCopyWithImpl<$Res, _$VehicleOwnershipInfoImpl>
    implements _$$VehicleOwnershipInfoImplCopyWith<$Res> {
  __$$VehicleOwnershipInfoImplCopyWithImpl(
    _$VehicleOwnershipInfoImpl _value,
    $Res Function(_$VehicleOwnershipInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VehicleOwnershipInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ownershipType = null,
    Object? ownerName = freezed,
    Object? ownershipStatus = null,
    Object? isPrimary = null,
    Object? assignedAt = freezed,
    Object? unassignedAt = freezed,
  }) {
    return _then(
      _$VehicleOwnershipInfoImpl(
        ownershipType: null == ownershipType
            ? _value.ownershipType
            : ownershipType // ignore: cast_nullable_to_non_nullable
                  as String,
        ownerName: freezed == ownerName
            ? _value.ownerName
            : ownerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        ownershipStatus: null == ownershipStatus
            ? _value.ownershipStatus
            : ownershipStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        isPrimary: null == isPrimary
            ? _value.isPrimary
            : isPrimary // ignore: cast_nullable_to_non_nullable
                  as bool,
        assignedAt: freezed == assignedAt
            ? _value.assignedAt
            : assignedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        unassignedAt: freezed == unassignedAt
            ? _value.unassignedAt
            : unassignedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VehicleOwnershipInfoImpl implements _VehicleOwnershipInfo {
  const _$VehicleOwnershipInfoImpl({
    required this.ownershipType,
    this.ownerName,
    this.ownershipStatus = 'ACTIVE',
    this.isPrimary = false,
    this.assignedAt,
    this.unassignedAt,
  });

  factory _$VehicleOwnershipInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$VehicleOwnershipInfoImplFromJson(json);

  @override
  final String ownershipType;
  @override
  final String? ownerName;
  @override
  @JsonKey()
  final String ownershipStatus;
  @override
  @JsonKey()
  final bool isPrimary;
  @override
  final String? assignedAt;
  @override
  final String? unassignedAt;

  @override
  String toString() {
    return 'VehicleOwnershipInfo(ownershipType: $ownershipType, ownerName: $ownerName, ownershipStatus: $ownershipStatus, isPrimary: $isPrimary, assignedAt: $assignedAt, unassignedAt: $unassignedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VehicleOwnershipInfoImpl &&
            (identical(other.ownershipType, ownershipType) ||
                other.ownershipType == ownershipType) &&
            (identical(other.ownerName, ownerName) ||
                other.ownerName == ownerName) &&
            (identical(other.ownershipStatus, ownershipStatus) ||
                other.ownershipStatus == ownershipStatus) &&
            (identical(other.isPrimary, isPrimary) ||
                other.isPrimary == isPrimary) &&
            (identical(other.assignedAt, assignedAt) ||
                other.assignedAt == assignedAt) &&
            (identical(other.unassignedAt, unassignedAt) ||
                other.unassignedAt == unassignedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    ownershipType,
    ownerName,
    ownershipStatus,
    isPrimary,
    assignedAt,
    unassignedAt,
  );

  /// Create a copy of VehicleOwnershipInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VehicleOwnershipInfoImplCopyWith<_$VehicleOwnershipInfoImpl>
  get copyWith =>
      __$$VehicleOwnershipInfoImplCopyWithImpl<_$VehicleOwnershipInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VehicleOwnershipInfoImplToJson(this);
  }
}

abstract class _VehicleOwnershipInfo implements VehicleOwnershipInfo {
  const factory _VehicleOwnershipInfo({
    required final String ownershipType,
    final String? ownerName,
    final String ownershipStatus,
    final bool isPrimary,
    final String? assignedAt,
    final String? unassignedAt,
  }) = _$VehicleOwnershipInfoImpl;

  factory _VehicleOwnershipInfo.fromJson(Map<String, dynamic> json) =
      _$VehicleOwnershipInfoImpl.fromJson;

  @override
  String get ownershipType;
  @override
  String? get ownerName;
  @override
  String get ownershipStatus;
  @override
  bool get isPrimary;
  @override
  String? get assignedAt;
  @override
  String? get unassignedAt;

  /// Create a copy of VehicleOwnershipInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VehicleOwnershipInfoImplCopyWith<_$VehicleOwnershipInfoImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VehicleEligibilityInfo _$VehicleEligibilityInfoFromJson(
  Map<String, dynamic> json,
) {
  return _VehicleEligibilityInfo.fromJson(json);
}

/// @nodoc
mixin _$VehicleEligibilityInfo {
  bool get isOperational => throw _privateConstructorUsedError;
  bool get canAcceptBookings => throw _privateConstructorUsedError;
  List<String> get reasons => throw _privateConstructorUsedError;

  /// Serializes this VehicleEligibilityInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VehicleEligibilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VehicleEligibilityInfoCopyWith<VehicleEligibilityInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VehicleEligibilityInfoCopyWith<$Res> {
  factory $VehicleEligibilityInfoCopyWith(
    VehicleEligibilityInfo value,
    $Res Function(VehicleEligibilityInfo) then,
  ) = _$VehicleEligibilityInfoCopyWithImpl<$Res, VehicleEligibilityInfo>;
  @useResult
  $Res call({bool isOperational, bool canAcceptBookings, List<String> reasons});
}

/// @nodoc
class _$VehicleEligibilityInfoCopyWithImpl<
  $Res,
  $Val extends VehicleEligibilityInfo
>
    implements $VehicleEligibilityInfoCopyWith<$Res> {
  _$VehicleEligibilityInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VehicleEligibilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOperational = null,
    Object? canAcceptBookings = null,
    Object? reasons = null,
  }) {
    return _then(
      _value.copyWith(
            isOperational: null == isOperational
                ? _value.isOperational
                : isOperational // ignore: cast_nullable_to_non_nullable
                      as bool,
            canAcceptBookings: null == canAcceptBookings
                ? _value.canAcceptBookings
                : canAcceptBookings // ignore: cast_nullable_to_non_nullable
                      as bool,
            reasons: null == reasons
                ? _value.reasons
                : reasons // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VehicleEligibilityInfoImplCopyWith<$Res>
    implements $VehicleEligibilityInfoCopyWith<$Res> {
  factory _$$VehicleEligibilityInfoImplCopyWith(
    _$VehicleEligibilityInfoImpl value,
    $Res Function(_$VehicleEligibilityInfoImpl) then,
  ) = __$$VehicleEligibilityInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isOperational, bool canAcceptBookings, List<String> reasons});
}

/// @nodoc
class __$$VehicleEligibilityInfoImplCopyWithImpl<$Res>
    extends
        _$VehicleEligibilityInfoCopyWithImpl<$Res, _$VehicleEligibilityInfoImpl>
    implements _$$VehicleEligibilityInfoImplCopyWith<$Res> {
  __$$VehicleEligibilityInfoImplCopyWithImpl(
    _$VehicleEligibilityInfoImpl _value,
    $Res Function(_$VehicleEligibilityInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VehicleEligibilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOperational = null,
    Object? canAcceptBookings = null,
    Object? reasons = null,
  }) {
    return _then(
      _$VehicleEligibilityInfoImpl(
        isOperational: null == isOperational
            ? _value.isOperational
            : isOperational // ignore: cast_nullable_to_non_nullable
                  as bool,
        canAcceptBookings: null == canAcceptBookings
            ? _value.canAcceptBookings
            : canAcceptBookings // ignore: cast_nullable_to_non_nullable
                  as bool,
        reasons: null == reasons
            ? _value._reasons
            : reasons // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VehicleEligibilityInfoImpl implements _VehicleEligibilityInfo {
  const _$VehicleEligibilityInfoImpl({
    this.isOperational = false,
    this.canAcceptBookings = false,
    final List<String> reasons = const <String>[],
  }) : _reasons = reasons;

  factory _$VehicleEligibilityInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$VehicleEligibilityInfoImplFromJson(json);

  @override
  @JsonKey()
  final bool isOperational;
  @override
  @JsonKey()
  final bool canAcceptBookings;
  final List<String> _reasons;
  @override
  @JsonKey()
  List<String> get reasons {
    if (_reasons is EqualUnmodifiableListView) return _reasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reasons);
  }

  @override
  String toString() {
    return 'VehicleEligibilityInfo(isOperational: $isOperational, canAcceptBookings: $canAcceptBookings, reasons: $reasons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VehicleEligibilityInfoImpl &&
            (identical(other.isOperational, isOperational) ||
                other.isOperational == isOperational) &&
            (identical(other.canAcceptBookings, canAcceptBookings) ||
                other.canAcceptBookings == canAcceptBookings) &&
            const DeepCollectionEquality().equals(other._reasons, _reasons));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isOperational,
    canAcceptBookings,
    const DeepCollectionEquality().hash(_reasons),
  );

  /// Create a copy of VehicleEligibilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VehicleEligibilityInfoImplCopyWith<_$VehicleEligibilityInfoImpl>
  get copyWith =>
      __$$VehicleEligibilityInfoImplCopyWithImpl<_$VehicleEligibilityInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VehicleEligibilityInfoImplToJson(this);
  }
}

abstract class _VehicleEligibilityInfo implements VehicleEligibilityInfo {
  const factory _VehicleEligibilityInfo({
    final bool isOperational,
    final bool canAcceptBookings,
    final List<String> reasons,
  }) = _$VehicleEligibilityInfoImpl;

  factory _VehicleEligibilityInfo.fromJson(Map<String, dynamic> json) =
      _$VehicleEligibilityInfoImpl.fromJson;

  @override
  bool get isOperational;
  @override
  bool get canAcceptBookings;
  @override
  List<String> get reasons;

  /// Create a copy of VehicleEligibilityInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VehicleEligibilityInfoImplCopyWith<_$VehicleEligibilityInfoImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VehicleDocumentModel _$VehicleDocumentModelFromJson(Map<String, dynamic> json) {
  return _VehicleDocumentModel.fromJson(json);
}

/// @nodoc
mixin _$VehicleDocumentModel {
  String get id => throw _privateConstructorUsedError;
  String get vehicleId => throw _privateConstructorUsedError;
  String get documentType => throw _privateConstructorUsedError;
  String? get documentStorageKey => throw _privateConstructorUsedError;
  String? get expiryDate => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get reviewedBy => throw _privateConstructorUsedError;
  String? get reviewedAt => throw _privateConstructorUsedError;
  String get uploadedAt => throw _privateConstructorUsedError;
  bool get isExpired => throw _privateConstructorUsedError;
  bool get isExpiringSoon => throw _privateConstructorUsedError;
  int get daysRemaining => throw _privateConstructorUsedError;

  /// Serializes this VehicleDocumentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VehicleDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VehicleDocumentModelCopyWith<VehicleDocumentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VehicleDocumentModelCopyWith<$Res> {
  factory $VehicleDocumentModelCopyWith(
    VehicleDocumentModel value,
    $Res Function(VehicleDocumentModel) then,
  ) = _$VehicleDocumentModelCopyWithImpl<$Res, VehicleDocumentModel>;
  @useResult
  $Res call({
    String id,
    String vehicleId,
    String documentType,
    String? documentStorageKey,
    String? expiryDate,
    String verificationStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    String uploadedAt,
    bool isExpired,
    bool isExpiringSoon,
    int daysRemaining,
  });
}

/// @nodoc
class _$VehicleDocumentModelCopyWithImpl<
  $Res,
  $Val extends VehicleDocumentModel
>
    implements $VehicleDocumentModelCopyWith<$Res> {
  _$VehicleDocumentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VehicleDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? documentType = null,
    Object? documentStorageKey = freezed,
    Object? expiryDate = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? uploadedAt = null,
    Object? isExpired = null,
    Object? isExpiringSoon = null,
    Object? daysRemaining = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            vehicleId: null == vehicleId
                ? _value.vehicleId
                : vehicleId // ignore: cast_nullable_to_non_nullable
                      as String,
            documentType: null == documentType
                ? _value.documentType
                : documentType // ignore: cast_nullable_to_non_nullable
                      as String,
            documentStorageKey: freezed == documentStorageKey
                ? _value.documentStorageKey
                : documentStorageKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            reviewedBy: freezed == reviewedBy
                ? _value.reviewedBy
                : reviewedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            reviewedAt: freezed == reviewedAt
                ? _value.reviewedAt
                : reviewedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            uploadedAt: null == uploadedAt
                ? _value.uploadedAt
                : uploadedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            isExpired: null == isExpired
                ? _value.isExpired
                : isExpired // ignore: cast_nullable_to_non_nullable
                      as bool,
            isExpiringSoon: null == isExpiringSoon
                ? _value.isExpiringSoon
                : isExpiringSoon // ignore: cast_nullable_to_non_nullable
                      as bool,
            daysRemaining: null == daysRemaining
                ? _value.daysRemaining
                : daysRemaining // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VehicleDocumentModelImplCopyWith<$Res>
    implements $VehicleDocumentModelCopyWith<$Res> {
  factory _$$VehicleDocumentModelImplCopyWith(
    _$VehicleDocumentModelImpl value,
    $Res Function(_$VehicleDocumentModelImpl) then,
  ) = __$$VehicleDocumentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String vehicleId,
    String documentType,
    String? documentStorageKey,
    String? expiryDate,
    String verificationStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    String uploadedAt,
    bool isExpired,
    bool isExpiringSoon,
    int daysRemaining,
  });
}

/// @nodoc
class __$$VehicleDocumentModelImplCopyWithImpl<$Res>
    extends _$VehicleDocumentModelCopyWithImpl<$Res, _$VehicleDocumentModelImpl>
    implements _$$VehicleDocumentModelImplCopyWith<$Res> {
  __$$VehicleDocumentModelImplCopyWithImpl(
    _$VehicleDocumentModelImpl _value,
    $Res Function(_$VehicleDocumentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VehicleDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? documentType = null,
    Object? documentStorageKey = freezed,
    Object? expiryDate = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? reviewedBy = freezed,
    Object? reviewedAt = freezed,
    Object? uploadedAt = null,
    Object? isExpired = null,
    Object? isExpiringSoon = null,
    Object? daysRemaining = null,
  }) {
    return _then(
      _$VehicleDocumentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleId: null == vehicleId
            ? _value.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        documentType: null == documentType
            ? _value.documentType
            : documentType // ignore: cast_nullable_to_non_nullable
                  as String,
        documentStorageKey: freezed == documentStorageKey
            ? _value.documentStorageKey
            : documentStorageKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedBy: freezed == reviewedBy
            ? _value.reviewedBy
            : reviewedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        reviewedAt: freezed == reviewedAt
            ? _value.reviewedAt
            : reviewedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        uploadedAt: null == uploadedAt
            ? _value.uploadedAt
            : uploadedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        isExpired: null == isExpired
            ? _value.isExpired
            : isExpired // ignore: cast_nullable_to_non_nullable
                  as bool,
        isExpiringSoon: null == isExpiringSoon
            ? _value.isExpiringSoon
            : isExpiringSoon // ignore: cast_nullable_to_non_nullable
                  as bool,
        daysRemaining: null == daysRemaining
            ? _value.daysRemaining
            : daysRemaining // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VehicleDocumentModelImpl implements _VehicleDocumentModel {
  const _$VehicleDocumentModelImpl({
    required this.id,
    required this.vehicleId,
    required this.documentType,
    this.documentStorageKey,
    this.expiryDate,
    this.verificationStatus = 'PENDING',
    this.rejectionReason,
    this.reviewedBy,
    this.reviewedAt,
    required this.uploadedAt,
    this.isExpired = false,
    this.isExpiringSoon = false,
    this.daysRemaining = -1,
  });

  factory _$VehicleDocumentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$VehicleDocumentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String vehicleId;
  @override
  final String documentType;
  @override
  final String? documentStorageKey;
  @override
  final String? expiryDate;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  final String? rejectionReason;
  @override
  final String? reviewedBy;
  @override
  final String? reviewedAt;
  @override
  final String uploadedAt;
  @override
  @JsonKey()
  final bool isExpired;
  @override
  @JsonKey()
  final bool isExpiringSoon;
  @override
  @JsonKey()
  final int daysRemaining;

  @override
  String toString() {
    return 'VehicleDocumentModel(id: $id, vehicleId: $vehicleId, documentType: $documentType, documentStorageKey: $documentStorageKey, expiryDate: $expiryDate, verificationStatus: $verificationStatus, rejectionReason: $rejectionReason, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, uploadedAt: $uploadedAt, isExpired: $isExpired, isExpiringSoon: $isExpiringSoon, daysRemaining: $daysRemaining)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VehicleDocumentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.documentType, documentType) ||
                other.documentType == documentType) &&
            (identical(other.documentStorageKey, documentStorageKey) ||
                other.documentStorageKey == documentStorageKey) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.reviewedBy, reviewedBy) ||
                other.reviewedBy == reviewedBy) &&
            (identical(other.reviewedAt, reviewedAt) ||
                other.reviewedAt == reviewedAt) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt) &&
            (identical(other.isExpired, isExpired) ||
                other.isExpired == isExpired) &&
            (identical(other.isExpiringSoon, isExpiringSoon) ||
                other.isExpiringSoon == isExpiringSoon) &&
            (identical(other.daysRemaining, daysRemaining) ||
                other.daysRemaining == daysRemaining));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vehicleId,
    documentType,
    documentStorageKey,
    expiryDate,
    verificationStatus,
    rejectionReason,
    reviewedBy,
    reviewedAt,
    uploadedAt,
    isExpired,
    isExpiringSoon,
    daysRemaining,
  );

  /// Create a copy of VehicleDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VehicleDocumentModelImplCopyWith<_$VehicleDocumentModelImpl>
  get copyWith =>
      __$$VehicleDocumentModelImplCopyWithImpl<_$VehicleDocumentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VehicleDocumentModelImplToJson(this);
  }
}

abstract class _VehicleDocumentModel implements VehicleDocumentModel {
  const factory _VehicleDocumentModel({
    required final String id,
    required final String vehicleId,
    required final String documentType,
    final String? documentStorageKey,
    final String? expiryDate,
    final String verificationStatus,
    final String? rejectionReason,
    final String? reviewedBy,
    final String? reviewedAt,
    required final String uploadedAt,
    final bool isExpired,
    final bool isExpiringSoon,
    final int daysRemaining,
  }) = _$VehicleDocumentModelImpl;

  factory _VehicleDocumentModel.fromJson(Map<String, dynamic> json) =
      _$VehicleDocumentModelImpl.fromJson;

  @override
  String get id;
  @override
  String get vehicleId;
  @override
  String get documentType;
  @override
  String? get documentStorageKey;
  @override
  String? get expiryDate;
  @override
  String get verificationStatus;
  @override
  String? get rejectionReason;
  @override
  String? get reviewedBy;
  @override
  String? get reviewedAt;
  @override
  String get uploadedAt;
  @override
  bool get isExpired;
  @override
  bool get isExpiringSoon;
  @override
  int get daysRemaining;

  /// Create a copy of VehicleDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VehicleDocumentModelImplCopyWith<_$VehicleDocumentModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VehicleModel _$VehicleModelFromJson(Map<String, dynamic> json) {
  return _VehicleModel.fromJson(json);
}

/// @nodoc
mixin _$VehicleModel {
  String get id => throw _privateConstructorUsedError;
  String? get vehicleTypeId => throw _privateConstructorUsedError;
  VehicleTypeModel? get vehicleType => throw _privateConstructorUsedError;
  String get registrationNumber => throw _privateConstructorUsedError;
  String? get make => throw _privateConstructorUsedError;
  String? get model => throw _privateConstructorUsedError;
  int? get manufacturingYear => throw _privateConstructorUsedError;
  String? get rcNumber => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  bool get isPrimary => throw _privateConstructorUsedError;
  bool get operationalStatus => throw _privateConstructorUsedError;
  bool get hasExpiredDocuments => throw _privateConstructorUsedError;
  VehicleOwnershipInfo? get ownership => throw _privateConstructorUsedError;
  VehicleEligibilityInfo? get operationalEligibility =>
      throw _privateConstructorUsedError;
  List<VehicleDocumentModel> get documents =>
      throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this VehicleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VehicleModelCopyWith<VehicleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VehicleModelCopyWith<$Res> {
  factory $VehicleModelCopyWith(
    VehicleModel value,
    $Res Function(VehicleModel) then,
  ) = _$VehicleModelCopyWithImpl<$Res, VehicleModel>;
  @useResult
  $Res call({
    String id,
    String? vehicleTypeId,
    VehicleTypeModel? vehicleType,
    String registrationNumber,
    String? make,
    String? model,
    int? manufacturingYear,
    String? rcNumber,
    String verificationStatus,
    String? rejectionReason,
    bool isActive,
    bool isPrimary,
    bool operationalStatus,
    bool hasExpiredDocuments,
    VehicleOwnershipInfo? ownership,
    VehicleEligibilityInfo? operationalEligibility,
    List<VehicleDocumentModel> documents,
    String? createdAt,
    String? updatedAt,
  });

  $VehicleTypeModelCopyWith<$Res>? get vehicleType;
  $VehicleOwnershipInfoCopyWith<$Res>? get ownership;
  $VehicleEligibilityInfoCopyWith<$Res>? get operationalEligibility;
}

/// @nodoc
class _$VehicleModelCopyWithImpl<$Res, $Val extends VehicleModel>
    implements $VehicleModelCopyWith<$Res> {
  _$VehicleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleTypeId = freezed,
    Object? vehicleType = freezed,
    Object? registrationNumber = null,
    Object? make = freezed,
    Object? model = freezed,
    Object? manufacturingYear = freezed,
    Object? rcNumber = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? isActive = null,
    Object? isPrimary = null,
    Object? operationalStatus = null,
    Object? hasExpiredDocuments = null,
    Object? ownership = freezed,
    Object? operationalEligibility = freezed,
    Object? documents = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            vehicleTypeId: freezed == vehicleTypeId
                ? _value.vehicleTypeId
                : vehicleTypeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            vehicleType: freezed == vehicleType
                ? _value.vehicleType
                : vehicleType // ignore: cast_nullable_to_non_nullable
                      as VehicleTypeModel?,
            registrationNumber: null == registrationNumber
                ? _value.registrationNumber
                : registrationNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            make: freezed == make
                ? _value.make
                : make // ignore: cast_nullable_to_non_nullable
                      as String?,
            model: freezed == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String?,
            manufacturingYear: freezed == manufacturingYear
                ? _value.manufacturingYear
                : manufacturingYear // ignore: cast_nullable_to_non_nullable
                      as int?,
            rcNumber: freezed == rcNumber
                ? _value.rcNumber
                : rcNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            isPrimary: null == isPrimary
                ? _value.isPrimary
                : isPrimary // ignore: cast_nullable_to_non_nullable
                      as bool,
            operationalStatus: null == operationalStatus
                ? _value.operationalStatus
                : operationalStatus // ignore: cast_nullable_to_non_nullable
                      as bool,
            hasExpiredDocuments: null == hasExpiredDocuments
                ? _value.hasExpiredDocuments
                : hasExpiredDocuments // ignore: cast_nullable_to_non_nullable
                      as bool,
            ownership: freezed == ownership
                ? _value.ownership
                : ownership // ignore: cast_nullable_to_non_nullable
                      as VehicleOwnershipInfo?,
            operationalEligibility: freezed == operationalEligibility
                ? _value.operationalEligibility
                : operationalEligibility // ignore: cast_nullable_to_non_nullable
                      as VehicleEligibilityInfo?,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<VehicleDocumentModel>,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleTypeModelCopyWith<$Res>? get vehicleType {
    if (_value.vehicleType == null) {
      return null;
    }

    return $VehicleTypeModelCopyWith<$Res>(_value.vehicleType!, (value) {
      return _then(_value.copyWith(vehicleType: value) as $Val);
    });
  }

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleOwnershipInfoCopyWith<$Res>? get ownership {
    if (_value.ownership == null) {
      return null;
    }

    return $VehicleOwnershipInfoCopyWith<$Res>(_value.ownership!, (value) {
      return _then(_value.copyWith(ownership: value) as $Val);
    });
  }

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VehicleEligibilityInfoCopyWith<$Res>? get operationalEligibility {
    if (_value.operationalEligibility == null) {
      return null;
    }

    return $VehicleEligibilityInfoCopyWith<$Res>(
      _value.operationalEligibility!,
      (value) {
        return _then(_value.copyWith(operationalEligibility: value) as $Val);
      },
    );
  }
}

/// @nodoc
abstract class _$$VehicleModelImplCopyWith<$Res>
    implements $VehicleModelCopyWith<$Res> {
  factory _$$VehicleModelImplCopyWith(
    _$VehicleModelImpl value,
    $Res Function(_$VehicleModelImpl) then,
  ) = __$$VehicleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? vehicleTypeId,
    VehicleTypeModel? vehicleType,
    String registrationNumber,
    String? make,
    String? model,
    int? manufacturingYear,
    String? rcNumber,
    String verificationStatus,
    String? rejectionReason,
    bool isActive,
    bool isPrimary,
    bool operationalStatus,
    bool hasExpiredDocuments,
    VehicleOwnershipInfo? ownership,
    VehicleEligibilityInfo? operationalEligibility,
    List<VehicleDocumentModel> documents,
    String? createdAt,
    String? updatedAt,
  });

  @override
  $VehicleTypeModelCopyWith<$Res>? get vehicleType;
  @override
  $VehicleOwnershipInfoCopyWith<$Res>? get ownership;
  @override
  $VehicleEligibilityInfoCopyWith<$Res>? get operationalEligibility;
}

/// @nodoc
class __$$VehicleModelImplCopyWithImpl<$Res>
    extends _$VehicleModelCopyWithImpl<$Res, _$VehicleModelImpl>
    implements _$$VehicleModelImplCopyWith<$Res> {
  __$$VehicleModelImplCopyWithImpl(
    _$VehicleModelImpl _value,
    $Res Function(_$VehicleModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleTypeId = freezed,
    Object? vehicleType = freezed,
    Object? registrationNumber = null,
    Object? make = freezed,
    Object? model = freezed,
    Object? manufacturingYear = freezed,
    Object? rcNumber = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? isActive = null,
    Object? isPrimary = null,
    Object? operationalStatus = null,
    Object? hasExpiredDocuments = null,
    Object? ownership = freezed,
    Object? operationalEligibility = freezed,
    Object? documents = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$VehicleModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleTypeId: freezed == vehicleTypeId
            ? _value.vehicleTypeId
            : vehicleTypeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleType: freezed == vehicleType
            ? _value.vehicleType
            : vehicleType // ignore: cast_nullable_to_non_nullable
                  as VehicleTypeModel?,
        registrationNumber: null == registrationNumber
            ? _value.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        make: freezed == make
            ? _value.make
            : make // ignore: cast_nullable_to_non_nullable
                  as String?,
        model: freezed == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String?,
        manufacturingYear: freezed == manufacturingYear
            ? _value.manufacturingYear
            : manufacturingYear // ignore: cast_nullable_to_non_nullable
                  as int?,
        rcNumber: freezed == rcNumber
            ? _value.rcNumber
            : rcNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPrimary: null == isPrimary
            ? _value.isPrimary
            : isPrimary // ignore: cast_nullable_to_non_nullable
                  as bool,
        operationalStatus: null == operationalStatus
            ? _value.operationalStatus
            : operationalStatus // ignore: cast_nullable_to_non_nullable
                  as bool,
        hasExpiredDocuments: null == hasExpiredDocuments
            ? _value.hasExpiredDocuments
            : hasExpiredDocuments // ignore: cast_nullable_to_non_nullable
                  as bool,
        ownership: freezed == ownership
            ? _value.ownership
            : ownership // ignore: cast_nullable_to_non_nullable
                  as VehicleOwnershipInfo?,
        operationalEligibility: freezed == operationalEligibility
            ? _value.operationalEligibility
            : operationalEligibility // ignore: cast_nullable_to_non_nullable
                  as VehicleEligibilityInfo?,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<VehicleDocumentModel>,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VehicleModelImpl implements _VehicleModel {
  const _$VehicleModelImpl({
    required this.id,
    this.vehicleTypeId,
    this.vehicleType,
    required this.registrationNumber,
    this.make,
    this.model,
    this.manufacturingYear,
    this.rcNumber,
    this.verificationStatus = 'PENDING',
    this.rejectionReason,
    this.isActive = true,
    this.isPrimary = false,
    this.operationalStatus = false,
    this.hasExpiredDocuments = false,
    this.ownership,
    this.operationalEligibility,
    final List<VehicleDocumentModel> documents = const <VehicleDocumentModel>[],
    this.createdAt,
    this.updatedAt,
  }) : _documents = documents;

  factory _$VehicleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$VehicleModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? vehicleTypeId;
  @override
  final VehicleTypeModel? vehicleType;
  @override
  final String registrationNumber;
  @override
  final String? make;
  @override
  final String? model;
  @override
  final int? manufacturingYear;
  @override
  final String? rcNumber;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  final String? rejectionReason;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @JsonKey()
  final bool isPrimary;
  @override
  @JsonKey()
  final bool operationalStatus;
  @override
  @JsonKey()
  final bool hasExpiredDocuments;
  @override
  final VehicleOwnershipInfo? ownership;
  @override
  final VehicleEligibilityInfo? operationalEligibility;
  final List<VehicleDocumentModel> _documents;
  @override
  @JsonKey()
  List<VehicleDocumentModel> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'VehicleModel(id: $id, vehicleTypeId: $vehicleTypeId, vehicleType: $vehicleType, registrationNumber: $registrationNumber, make: $make, model: $model, manufacturingYear: $manufacturingYear, rcNumber: $rcNumber, verificationStatus: $verificationStatus, rejectionReason: $rejectionReason, isActive: $isActive, isPrimary: $isPrimary, operationalStatus: $operationalStatus, hasExpiredDocuments: $hasExpiredDocuments, ownership: $ownership, operationalEligibility: $operationalEligibility, documents: $documents, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VehicleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleTypeId, vehicleTypeId) ||
                other.vehicleTypeId == vehicleTypeId) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.make, make) || other.make == make) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.manufacturingYear, manufacturingYear) ||
                other.manufacturingYear == manufacturingYear) &&
            (identical(other.rcNumber, rcNumber) ||
                other.rcNumber == rcNumber) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isPrimary, isPrimary) ||
                other.isPrimary == isPrimary) &&
            (identical(other.operationalStatus, operationalStatus) ||
                other.operationalStatus == operationalStatus) &&
            (identical(other.hasExpiredDocuments, hasExpiredDocuments) ||
                other.hasExpiredDocuments == hasExpiredDocuments) &&
            (identical(other.ownership, ownership) ||
                other.ownership == ownership) &&
            (identical(other.operationalEligibility, operationalEligibility) ||
                other.operationalEligibility == operationalEligibility) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    vehicleTypeId,
    vehicleType,
    registrationNumber,
    make,
    model,
    manufacturingYear,
    rcNumber,
    verificationStatus,
    rejectionReason,
    isActive,
    isPrimary,
    operationalStatus,
    hasExpiredDocuments,
    ownership,
    operationalEligibility,
    const DeepCollectionEquality().hash(_documents),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VehicleModelImplCopyWith<_$VehicleModelImpl> get copyWith =>
      __$$VehicleModelImplCopyWithImpl<_$VehicleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VehicleModelImplToJson(this);
  }
}

abstract class _VehicleModel implements VehicleModel {
  const factory _VehicleModel({
    required final String id,
    final String? vehicleTypeId,
    final VehicleTypeModel? vehicleType,
    required final String registrationNumber,
    final String? make,
    final String? model,
    final int? manufacturingYear,
    final String? rcNumber,
    final String verificationStatus,
    final String? rejectionReason,
    final bool isActive,
    final bool isPrimary,
    final bool operationalStatus,
    final bool hasExpiredDocuments,
    final VehicleOwnershipInfo? ownership,
    final VehicleEligibilityInfo? operationalEligibility,
    final List<VehicleDocumentModel> documents,
    final String? createdAt,
    final String? updatedAt,
  }) = _$VehicleModelImpl;

  factory _VehicleModel.fromJson(Map<String, dynamic> json) =
      _$VehicleModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get vehicleTypeId;
  @override
  VehicleTypeModel? get vehicleType;
  @override
  String get registrationNumber;
  @override
  String? get make;
  @override
  String? get model;
  @override
  int? get manufacturingYear;
  @override
  String? get rcNumber;
  @override
  String get verificationStatus;
  @override
  String? get rejectionReason;
  @override
  bool get isActive;
  @override
  bool get isPrimary;
  @override
  bool get operationalStatus;
  @override
  bool get hasExpiredDocuments;
  @override
  VehicleOwnershipInfo? get ownership;
  @override
  VehicleEligibilityInfo? get operationalEligibility;
  @override
  List<VehicleDocumentModel> get documents;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;

  /// Create a copy of VehicleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VehicleModelImplCopyWith<_$VehicleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DriverKycCompliance _$DriverKycComplianceFromJson(Map<String, dynamic> json) {
  return _DriverKycCompliance.fromJson(json);
}

/// @nodoc
mixin _$DriverKycCompliance {
  bool get isValid => throw _privateConstructorUsedError;
  List<String> get missingTypes => throw _privateConstructorUsedError;
  List<String> get unverifiedTypes => throw _privateConstructorUsedError;
  List<String> get expiredTypes => throw _privateConstructorUsedError;
  List<String> get expiringSoonTypes => throw _privateConstructorUsedError;
  List<String> get incompatibleLicenceClasses =>
      throw _privateConstructorUsedError;
  List<String> get reasons => throw _privateConstructorUsedError;

  /// Serializes this DriverKycCompliance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverKycComplianceCopyWith<DriverKycCompliance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverKycComplianceCopyWith<$Res> {
  factory $DriverKycComplianceCopyWith(
    DriverKycCompliance value,
    $Res Function(DriverKycCompliance) then,
  ) = _$DriverKycComplianceCopyWithImpl<$Res, DriverKycCompliance>;
  @useResult
  $Res call({
    bool isValid,
    List<String> missingTypes,
    List<String> unverifiedTypes,
    List<String> expiredTypes,
    List<String> expiringSoonTypes,
    List<String> incompatibleLicenceClasses,
    List<String> reasons,
  });
}

/// @nodoc
class _$DriverKycComplianceCopyWithImpl<$Res, $Val extends DriverKycCompliance>
    implements $DriverKycComplianceCopyWith<$Res> {
  _$DriverKycComplianceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = null,
    Object? missingTypes = null,
    Object? unverifiedTypes = null,
    Object? expiredTypes = null,
    Object? expiringSoonTypes = null,
    Object? incompatibleLicenceClasses = null,
    Object? reasons = null,
  }) {
    return _then(
      _value.copyWith(
            isValid: null == isValid
                ? _value.isValid
                : isValid // ignore: cast_nullable_to_non_nullable
                      as bool,
            missingTypes: null == missingTypes
                ? _value.missingTypes
                : missingTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            unverifiedTypes: null == unverifiedTypes
                ? _value.unverifiedTypes
                : unverifiedTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            expiredTypes: null == expiredTypes
                ? _value.expiredTypes
                : expiredTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            expiringSoonTypes: null == expiringSoonTypes
                ? _value.expiringSoonTypes
                : expiringSoonTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            incompatibleLicenceClasses: null == incompatibleLicenceClasses
                ? _value.incompatibleLicenceClasses
                : incompatibleLicenceClasses // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            reasons: null == reasons
                ? _value.reasons
                : reasons // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DriverKycComplianceImplCopyWith<$Res>
    implements $DriverKycComplianceCopyWith<$Res> {
  factory _$$DriverKycComplianceImplCopyWith(
    _$DriverKycComplianceImpl value,
    $Res Function(_$DriverKycComplianceImpl) then,
  ) = __$$DriverKycComplianceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isValid,
    List<String> missingTypes,
    List<String> unverifiedTypes,
    List<String> expiredTypes,
    List<String> expiringSoonTypes,
    List<String> incompatibleLicenceClasses,
    List<String> reasons,
  });
}

/// @nodoc
class __$$DriverKycComplianceImplCopyWithImpl<$Res>
    extends _$DriverKycComplianceCopyWithImpl<$Res, _$DriverKycComplianceImpl>
    implements _$$DriverKycComplianceImplCopyWith<$Res> {
  __$$DriverKycComplianceImplCopyWithImpl(
    _$DriverKycComplianceImpl _value,
    $Res Function(_$DriverKycComplianceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = null,
    Object? missingTypes = null,
    Object? unverifiedTypes = null,
    Object? expiredTypes = null,
    Object? expiringSoonTypes = null,
    Object? incompatibleLicenceClasses = null,
    Object? reasons = null,
  }) {
    return _then(
      _$DriverKycComplianceImpl(
        isValid: null == isValid
            ? _value.isValid
            : isValid // ignore: cast_nullable_to_non_nullable
                  as bool,
        missingTypes: null == missingTypes
            ? _value._missingTypes
            : missingTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        unverifiedTypes: null == unverifiedTypes
            ? _value._unverifiedTypes
            : unverifiedTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        expiredTypes: null == expiredTypes
            ? _value._expiredTypes
            : expiredTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        expiringSoonTypes: null == expiringSoonTypes
            ? _value._expiringSoonTypes
            : expiringSoonTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        incompatibleLicenceClasses: null == incompatibleLicenceClasses
            ? _value._incompatibleLicenceClasses
            : incompatibleLicenceClasses // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        reasons: null == reasons
            ? _value._reasons
            : reasons // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverKycComplianceImpl implements _DriverKycCompliance {
  const _$DriverKycComplianceImpl({
    this.isValid = false,
    final List<String> missingTypes = const <String>[],
    final List<String> unverifiedTypes = const <String>[],
    final List<String> expiredTypes = const <String>[],
    final List<String> expiringSoonTypes = const <String>[],
    final List<String> incompatibleLicenceClasses = const <String>[],
    final List<String> reasons = const <String>[],
  }) : _missingTypes = missingTypes,
       _unverifiedTypes = unverifiedTypes,
       _expiredTypes = expiredTypes,
       _expiringSoonTypes = expiringSoonTypes,
       _incompatibleLicenceClasses = incompatibleLicenceClasses,
       _reasons = reasons;

  factory _$DriverKycComplianceImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverKycComplianceImplFromJson(json);

  @override
  @JsonKey()
  final bool isValid;
  final List<String> _missingTypes;
  @override
  @JsonKey()
  List<String> get missingTypes {
    if (_missingTypes is EqualUnmodifiableListView) return _missingTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingTypes);
  }

  final List<String> _unverifiedTypes;
  @override
  @JsonKey()
  List<String> get unverifiedTypes {
    if (_unverifiedTypes is EqualUnmodifiableListView) return _unverifiedTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unverifiedTypes);
  }

  final List<String> _expiredTypes;
  @override
  @JsonKey()
  List<String> get expiredTypes {
    if (_expiredTypes is EqualUnmodifiableListView) return _expiredTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expiredTypes);
  }

  final List<String> _expiringSoonTypes;
  @override
  @JsonKey()
  List<String> get expiringSoonTypes {
    if (_expiringSoonTypes is EqualUnmodifiableListView)
      return _expiringSoonTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expiringSoonTypes);
  }

  final List<String> _incompatibleLicenceClasses;
  @override
  @JsonKey()
  List<String> get incompatibleLicenceClasses {
    if (_incompatibleLicenceClasses is EqualUnmodifiableListView)
      return _incompatibleLicenceClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_incompatibleLicenceClasses);
  }

  final List<String> _reasons;
  @override
  @JsonKey()
  List<String> get reasons {
    if (_reasons is EqualUnmodifiableListView) return _reasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reasons);
  }

  @override
  String toString() {
    return 'DriverKycCompliance(isValid: $isValid, missingTypes: $missingTypes, unverifiedTypes: $unverifiedTypes, expiredTypes: $expiredTypes, expiringSoonTypes: $expiringSoonTypes, incompatibleLicenceClasses: $incompatibleLicenceClasses, reasons: $reasons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverKycComplianceImpl &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            const DeepCollectionEquality().equals(
              other._missingTypes,
              _missingTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._unverifiedTypes,
              _unverifiedTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._expiredTypes,
              _expiredTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._expiringSoonTypes,
              _expiringSoonTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._incompatibleLicenceClasses,
              _incompatibleLicenceClasses,
            ) &&
            const DeepCollectionEquality().equals(other._reasons, _reasons));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isValid,
    const DeepCollectionEquality().hash(_missingTypes),
    const DeepCollectionEquality().hash(_unverifiedTypes),
    const DeepCollectionEquality().hash(_expiredTypes),
    const DeepCollectionEquality().hash(_expiringSoonTypes),
    const DeepCollectionEquality().hash(_incompatibleLicenceClasses),
    const DeepCollectionEquality().hash(_reasons),
  );

  /// Create a copy of DriverKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverKycComplianceImplCopyWith<_$DriverKycComplianceImpl> get copyWith =>
      __$$DriverKycComplianceImplCopyWithImpl<_$DriverKycComplianceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverKycComplianceImplToJson(this);
  }
}

abstract class _DriverKycCompliance implements DriverKycCompliance {
  const factory _DriverKycCompliance({
    final bool isValid,
    final List<String> missingTypes,
    final List<String> unverifiedTypes,
    final List<String> expiredTypes,
    final List<String> expiringSoonTypes,
    final List<String> incompatibleLicenceClasses,
    final List<String> reasons,
  }) = _$DriverKycComplianceImpl;

  factory _DriverKycCompliance.fromJson(Map<String, dynamic> json) =
      _$DriverKycComplianceImpl.fromJson;

  @override
  bool get isValid;
  @override
  List<String> get missingTypes;
  @override
  List<String> get unverifiedTypes;
  @override
  List<String> get expiredTypes;
  @override
  List<String> get expiringSoonTypes;
  @override
  List<String> get incompatibleLicenceClasses;
  @override
  List<String> get reasons;

  /// Create a copy of DriverKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverKycComplianceImplCopyWith<_$DriverKycComplianceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DriverProfileModel _$DriverProfileModelFromJson(Map<String, dynamic> json) {
  return _DriverProfileModel.fromJson(json);
}

/// @nodoc
mixin _$DriverProfileModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get dateOfBirth => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;
  String? get licenceNumber => throw _privateConstructorUsedError;
  List<String> get licenceClasses => throw _privateConstructorUsedError;
  String? get licenceExpiryDate => throw _privateConstructorUsedError;
  String? get issuingAuthority => throw _privateConstructorUsedError;
  String get submissionStatus => throw _privateConstructorUsedError;
  String get approvalStatus => throw _privateConstructorUsedError;
  bool get isSuspended => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  List<String> get roles => throw _privateConstructorUsedError;
  DriverKycCompliance? get kycCompliance => throw _privateConstructorUsedError;

  /// Serializes this DriverProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverProfileModelCopyWith<DriverProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverProfileModelCopyWith<$Res> {
  factory $DriverProfileModelCopyWith(
    DriverProfileModel value,
    $Res Function(DriverProfileModel) then,
  ) = _$DriverProfileModelCopyWithImpl<$Res, DriverProfileModel>;
  @useResult
  $Res call({
    String id,
    String userId,
    String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? bio,
    int experienceYears,
    String? licenceNumber,
    List<String> licenceClasses,
    String? licenceExpiryDate,
    String? issuingAuthority,
    String submissionStatus,
    String approvalStatus,
    bool isSuspended,
    String? rejectionReason,
    String? createdAt,
    String? updatedAt,
    List<String> roles,
    DriverKycCompliance? kycCompliance,
  });

  $DriverKycComplianceCopyWith<$Res>? get kycCompliance;
}

/// @nodoc
class _$DriverProfileModelCopyWithImpl<$Res, $Val extends DriverProfileModel>
    implements $DriverProfileModelCopyWith<$Res> {
  _$DriverProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? firstName = null,
    Object? lastName = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? profileImageUrl = freezed,
    Object? bio = freezed,
    Object? experienceYears = null,
    Object? licenceNumber = freezed,
    Object? licenceClasses = null,
    Object? licenceExpiryDate = freezed,
    Object? issuingAuthority = freezed,
    Object? submissionStatus = null,
    Object? approvalStatus = null,
    Object? isSuspended = null,
    Object? rejectionReason = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? roles = null,
    Object? kycCompliance = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: freezed == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String?,
            dateOfBirth: freezed == dateOfBirth
                ? _value.dateOfBirth
                : dateOfBirth // ignore: cast_nullable_to_non_nullable
                      as String?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String?,
            profileImageUrl: freezed == profileImageUrl
                ? _value.profileImageUrl
                : profileImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            bio: freezed == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String?,
            experienceYears: null == experienceYears
                ? _value.experienceYears
                : experienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            licenceNumber: freezed == licenceNumber
                ? _value.licenceNumber
                : licenceNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            licenceClasses: null == licenceClasses
                ? _value.licenceClasses
                : licenceClasses // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            licenceExpiryDate: freezed == licenceExpiryDate
                ? _value.licenceExpiryDate
                : licenceExpiryDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            issuingAuthority: freezed == issuingAuthority
                ? _value.issuingAuthority
                : issuingAuthority // ignore: cast_nullable_to_non_nullable
                      as String?,
            submissionStatus: null == submissionStatus
                ? _value.submissionStatus
                : submissionStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            approvalStatus: null == approvalStatus
                ? _value.approvalStatus
                : approvalStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            isSuspended: null == isSuspended
                ? _value.isSuspended
                : isSuspended // ignore: cast_nullable_to_non_nullable
                      as bool,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            roles: null == roles
                ? _value.roles
                : roles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            kycCompliance: freezed == kycCompliance
                ? _value.kycCompliance
                : kycCompliance // ignore: cast_nullable_to_non_nullable
                      as DriverKycCompliance?,
          )
          as $Val,
    );
  }

  /// Create a copy of DriverProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DriverKycComplianceCopyWith<$Res>? get kycCompliance {
    if (_value.kycCompliance == null) {
      return null;
    }

    return $DriverKycComplianceCopyWith<$Res>(_value.kycCompliance!, (value) {
      return _then(_value.copyWith(kycCompliance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DriverProfileModelImplCopyWith<$Res>
    implements $DriverProfileModelCopyWith<$Res> {
  factory _$$DriverProfileModelImplCopyWith(
    _$DriverProfileModelImpl value,
    $Res Function(_$DriverProfileModelImpl) then,
  ) = __$$DriverProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? bio,
    int experienceYears,
    String? licenceNumber,
    List<String> licenceClasses,
    String? licenceExpiryDate,
    String? issuingAuthority,
    String submissionStatus,
    String approvalStatus,
    bool isSuspended,
    String? rejectionReason,
    String? createdAt,
    String? updatedAt,
    List<String> roles,
    DriverKycCompliance? kycCompliance,
  });

  @override
  $DriverKycComplianceCopyWith<$Res>? get kycCompliance;
}

/// @nodoc
class __$$DriverProfileModelImplCopyWithImpl<$Res>
    extends _$DriverProfileModelCopyWithImpl<$Res, _$DriverProfileModelImpl>
    implements _$$DriverProfileModelImplCopyWith<$Res> {
  __$$DriverProfileModelImplCopyWithImpl(
    _$DriverProfileModelImpl _value,
    $Res Function(_$DriverProfileModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? firstName = null,
    Object? lastName = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? profileImageUrl = freezed,
    Object? bio = freezed,
    Object? experienceYears = null,
    Object? licenceNumber = freezed,
    Object? licenceClasses = null,
    Object? licenceExpiryDate = freezed,
    Object? issuingAuthority = freezed,
    Object? submissionStatus = null,
    Object? approvalStatus = null,
    Object? isSuspended = null,
    Object? rejectionReason = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? roles = null,
    Object? kycCompliance = freezed,
  }) {
    return _then(
      _$DriverProfileModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: freezed == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        dateOfBirth: freezed == dateOfBirth
            ? _value.dateOfBirth
            : dateOfBirth // ignore: cast_nullable_to_non_nullable
                  as String?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String?,
        profileImageUrl: freezed == profileImageUrl
            ? _value.profileImageUrl
            : profileImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        bio: freezed == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String?,
        experienceYears: null == experienceYears
            ? _value.experienceYears
            : experienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        licenceNumber: freezed == licenceNumber
            ? _value.licenceNumber
            : licenceNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        licenceClasses: null == licenceClasses
            ? _value._licenceClasses
            : licenceClasses // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        licenceExpiryDate: freezed == licenceExpiryDate
            ? _value.licenceExpiryDate
            : licenceExpiryDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        issuingAuthority: freezed == issuingAuthority
            ? _value.issuingAuthority
            : issuingAuthority // ignore: cast_nullable_to_non_nullable
                  as String?,
        submissionStatus: null == submissionStatus
            ? _value.submissionStatus
            : submissionStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        approvalStatus: null == approvalStatus
            ? _value.approvalStatus
            : approvalStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        isSuspended: null == isSuspended
            ? _value.isSuspended
            : isSuspended // ignore: cast_nullable_to_non_nullable
                  as bool,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        roles: null == roles
            ? _value._roles
            : roles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        kycCompliance: freezed == kycCompliance
            ? _value.kycCompliance
            : kycCompliance // ignore: cast_nullable_to_non_nullable
                  as DriverKycCompliance?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverProfileModelImpl implements _DriverProfileModel {
  const _$DriverProfileModelImpl({
    required this.id,
    required this.userId,
    required this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.gender,
    this.profileImageUrl,
    this.bio,
    this.experienceYears = 0,
    this.licenceNumber,
    final List<String> licenceClasses = const <String>[],
    this.licenceExpiryDate,
    this.issuingAuthority,
    this.submissionStatus = 'DRAFT',
    this.approvalStatus = 'PENDING',
    this.isSuspended = false,
    this.rejectionReason,
    this.createdAt,
    this.updatedAt,
    final List<String> roles = const <String>[],
    this.kycCompliance,
  }) : _licenceClasses = licenceClasses,
       _roles = roles;

  factory _$DriverProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverProfileModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String firstName;
  @override
  final String? lastName;
  @override
  final String? dateOfBirth;
  @override
  final String? gender;
  @override
  final String? profileImageUrl;
  @override
  final String? bio;
  @override
  @JsonKey()
  final int experienceYears;
  @override
  final String? licenceNumber;
  final List<String> _licenceClasses;
  @override
  @JsonKey()
  List<String> get licenceClasses {
    if (_licenceClasses is EqualUnmodifiableListView) return _licenceClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_licenceClasses);
  }

  @override
  final String? licenceExpiryDate;
  @override
  final String? issuingAuthority;
  @override
  @JsonKey()
  final String submissionStatus;
  @override
  @JsonKey()
  final String approvalStatus;
  @override
  @JsonKey()
  final bool isSuspended;
  @override
  final String? rejectionReason;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  final List<String> _roles;
  @override
  @JsonKey()
  List<String> get roles {
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_roles);
  }

  @override
  final DriverKycCompliance? kycCompliance;

  @override
  String toString() {
    return 'DriverProfileModel(id: $id, userId: $userId, firstName: $firstName, lastName: $lastName, dateOfBirth: $dateOfBirth, gender: $gender, profileImageUrl: $profileImageUrl, bio: $bio, experienceYears: $experienceYears, licenceNumber: $licenceNumber, licenceClasses: $licenceClasses, licenceExpiryDate: $licenceExpiryDate, issuingAuthority: $issuingAuthority, submissionStatus: $submissionStatus, approvalStatus: $approvalStatus, isSuspended: $isSuspended, rejectionReason: $rejectionReason, createdAt: $createdAt, updatedAt: $updatedAt, roles: $roles, kycCompliance: $kycCompliance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverProfileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears) &&
            (identical(other.licenceNumber, licenceNumber) ||
                other.licenceNumber == licenceNumber) &&
            const DeepCollectionEquality().equals(
              other._licenceClasses,
              _licenceClasses,
            ) &&
            (identical(other.licenceExpiryDate, licenceExpiryDate) ||
                other.licenceExpiryDate == licenceExpiryDate) &&
            (identical(other.issuingAuthority, issuingAuthority) ||
                other.issuingAuthority == issuingAuthority) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.approvalStatus, approvalStatus) ||
                other.approvalStatus == approvalStatus) &&
            (identical(other.isSuspended, isSuspended) ||
                other.isSuspended == isSuspended) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._roles, _roles) &&
            (identical(other.kycCompliance, kycCompliance) ||
                other.kycCompliance == kycCompliance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    userId,
    firstName,
    lastName,
    dateOfBirth,
    gender,
    profileImageUrl,
    bio,
    experienceYears,
    licenceNumber,
    const DeepCollectionEquality().hash(_licenceClasses),
    licenceExpiryDate,
    issuingAuthority,
    submissionStatus,
    approvalStatus,
    isSuspended,
    rejectionReason,
    createdAt,
    updatedAt,
    const DeepCollectionEquality().hash(_roles),
    kycCompliance,
  ]);

  /// Create a copy of DriverProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverProfileModelImplCopyWith<_$DriverProfileModelImpl> get copyWith =>
      __$$DriverProfileModelImplCopyWithImpl<_$DriverProfileModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverProfileModelImplToJson(this);
  }
}

abstract class _DriverProfileModel implements DriverProfileModel {
  const factory _DriverProfileModel({
    required final String id,
    required final String userId,
    required final String firstName,
    final String? lastName,
    final String? dateOfBirth,
    final String? gender,
    final String? profileImageUrl,
    final String? bio,
    final int experienceYears,
    final String? licenceNumber,
    final List<String> licenceClasses,
    final String? licenceExpiryDate,
    final String? issuingAuthority,
    final String submissionStatus,
    final String approvalStatus,
    final bool isSuspended,
    final String? rejectionReason,
    final String? createdAt,
    final String? updatedAt,
    final List<String> roles,
    final DriverKycCompliance? kycCompliance,
  }) = _$DriverProfileModelImpl;

  factory _DriverProfileModel.fromJson(Map<String, dynamic> json) =
      _$DriverProfileModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get firstName;
  @override
  String? get lastName;
  @override
  String? get dateOfBirth;
  @override
  String? get gender;
  @override
  String? get profileImageUrl;
  @override
  String? get bio;
  @override
  int get experienceYears;
  @override
  String? get licenceNumber;
  @override
  List<String> get licenceClasses;
  @override
  String? get licenceExpiryDate;
  @override
  String? get issuingAuthority;
  @override
  String get submissionStatus;
  @override
  String get approvalStatus;
  @override
  bool get isSuspended;
  @override
  String? get rejectionReason;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  List<String> get roles;
  @override
  DriverKycCompliance? get kycCompliance;

  /// Create a copy of DriverProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverProfileModelImplCopyWith<_$DriverProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DriverDocumentModel _$DriverDocumentModelFromJson(Map<String, dynamic> json) {
  return _DriverDocumentModel.fromJson(json);
}

/// @nodoc
mixin _$DriverDocumentModel {
  String get id => throw _privateConstructorUsedError;
  String? get driverId => throw _privateConstructorUsedError;
  String get documentType => throw _privateConstructorUsedError;
  String? get documentNumber => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get expiryDate => throw _privateConstructorUsedError;
  String get uploadedAt => throw _privateConstructorUsedError;
  bool get isLatest => throw _privateConstructorUsedError;
  bool get isExpired => throw _privateConstructorUsedError;
  bool get isExpiringSoon => throw _privateConstructorUsedError;
  int get daysRemaining => throw _privateConstructorUsedError;
  bool get hasFile => throw _privateConstructorUsedError;

  /// Serializes this DriverDocumentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverDocumentModelCopyWith<DriverDocumentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverDocumentModelCopyWith<$Res> {
  factory $DriverDocumentModelCopyWith(
    DriverDocumentModel value,
    $Res Function(DriverDocumentModel) then,
  ) = _$DriverDocumentModelCopyWithImpl<$Res, DriverDocumentModel>;
  @useResult
  $Res call({
    String id,
    String? driverId,
    String documentType,
    String? documentNumber,
    String verificationStatus,
    String? rejectionReason,
    String? expiryDate,
    String uploadedAt,
    bool isLatest,
    bool isExpired,
    bool isExpiringSoon,
    int daysRemaining,
    bool hasFile,
  });
}

/// @nodoc
class _$DriverDocumentModelCopyWithImpl<$Res, $Val extends DriverDocumentModel>
    implements $DriverDocumentModelCopyWith<$Res> {
  _$DriverDocumentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = freezed,
    Object? documentType = null,
    Object? documentNumber = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? expiryDate = freezed,
    Object? uploadedAt = null,
    Object? isLatest = null,
    Object? isExpired = null,
    Object? isExpiringSoon = null,
    Object? daysRemaining = null,
    Object? hasFile = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            driverId: freezed == driverId
                ? _value.driverId
                : driverId // ignore: cast_nullable_to_non_nullable
                      as String?,
            documentType: null == documentType
                ? _value.documentType
                : documentType // ignore: cast_nullable_to_non_nullable
                      as String,
            documentNumber: freezed == documentNumber
                ? _value.documentNumber
                : documentNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            uploadedAt: null == uploadedAt
                ? _value.uploadedAt
                : uploadedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            isLatest: null == isLatest
                ? _value.isLatest
                : isLatest // ignore: cast_nullable_to_non_nullable
                      as bool,
            isExpired: null == isExpired
                ? _value.isExpired
                : isExpired // ignore: cast_nullable_to_non_nullable
                      as bool,
            isExpiringSoon: null == isExpiringSoon
                ? _value.isExpiringSoon
                : isExpiringSoon // ignore: cast_nullable_to_non_nullable
                      as bool,
            daysRemaining: null == daysRemaining
                ? _value.daysRemaining
                : daysRemaining // ignore: cast_nullable_to_non_nullable
                      as int,
            hasFile: null == hasFile
                ? _value.hasFile
                : hasFile // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DriverDocumentModelImplCopyWith<$Res>
    implements $DriverDocumentModelCopyWith<$Res> {
  factory _$$DriverDocumentModelImplCopyWith(
    _$DriverDocumentModelImpl value,
    $Res Function(_$DriverDocumentModelImpl) then,
  ) = __$$DriverDocumentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? driverId,
    String documentType,
    String? documentNumber,
    String verificationStatus,
    String? rejectionReason,
    String? expiryDate,
    String uploadedAt,
    bool isLatest,
    bool isExpired,
    bool isExpiringSoon,
    int daysRemaining,
    bool hasFile,
  });
}

/// @nodoc
class __$$DriverDocumentModelImplCopyWithImpl<$Res>
    extends _$DriverDocumentModelCopyWithImpl<$Res, _$DriverDocumentModelImpl>
    implements _$$DriverDocumentModelImplCopyWith<$Res> {
  __$$DriverDocumentModelImplCopyWithImpl(
    _$DriverDocumentModelImpl _value,
    $Res Function(_$DriverDocumentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = freezed,
    Object? documentType = null,
    Object? documentNumber = freezed,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? expiryDate = freezed,
    Object? uploadedAt = null,
    Object? isLatest = null,
    Object? isExpired = null,
    Object? isExpiringSoon = null,
    Object? daysRemaining = null,
    Object? hasFile = null,
  }) {
    return _then(
      _$DriverDocumentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        driverId: freezed == driverId
            ? _value.driverId
            : driverId // ignore: cast_nullable_to_non_nullable
                  as String?,
        documentType: null == documentType
            ? _value.documentType
            : documentType // ignore: cast_nullable_to_non_nullable
                  as String,
        documentNumber: freezed == documentNumber
            ? _value.documentNumber
            : documentNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        uploadedAt: null == uploadedAt
            ? _value.uploadedAt
            : uploadedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        isLatest: null == isLatest
            ? _value.isLatest
            : isLatest // ignore: cast_nullable_to_non_nullable
                  as bool,
        isExpired: null == isExpired
            ? _value.isExpired
            : isExpired // ignore: cast_nullable_to_non_nullable
                  as bool,
        isExpiringSoon: null == isExpiringSoon
            ? _value.isExpiringSoon
            : isExpiringSoon // ignore: cast_nullable_to_non_nullable
                  as bool,
        daysRemaining: null == daysRemaining
            ? _value.daysRemaining
            : daysRemaining // ignore: cast_nullable_to_non_nullable
                  as int,
        hasFile: null == hasFile
            ? _value.hasFile
            : hasFile // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverDocumentModelImpl implements _DriverDocumentModel {
  const _$DriverDocumentModelImpl({
    required this.id,
    this.driverId,
    required this.documentType,
    this.documentNumber,
    this.verificationStatus = 'PENDING',
    this.rejectionReason,
    this.expiryDate,
    required this.uploadedAt,
    this.isLatest = true,
    this.isExpired = false,
    this.isExpiringSoon = false,
    this.daysRemaining = -1,
    this.hasFile = true,
  });

  factory _$DriverDocumentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverDocumentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? driverId;
  @override
  final String documentType;
  @override
  final String? documentNumber;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  final String? rejectionReason;
  @override
  final String? expiryDate;
  @override
  final String uploadedAt;
  @override
  @JsonKey()
  final bool isLatest;
  @override
  @JsonKey()
  final bool isExpired;
  @override
  @JsonKey()
  final bool isExpiringSoon;
  @override
  @JsonKey()
  final int daysRemaining;
  @override
  @JsonKey()
  final bool hasFile;

  @override
  String toString() {
    return 'DriverDocumentModel(id: $id, driverId: $driverId, documentType: $documentType, documentNumber: $documentNumber, verificationStatus: $verificationStatus, rejectionReason: $rejectionReason, expiryDate: $expiryDate, uploadedAt: $uploadedAt, isLatest: $isLatest, isExpired: $isExpired, isExpiringSoon: $isExpiringSoon, daysRemaining: $daysRemaining, hasFile: $hasFile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverDocumentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.documentType, documentType) ||
                other.documentType == documentType) &&
            (identical(other.documentNumber, documentNumber) ||
                other.documentNumber == documentNumber) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt) &&
            (identical(other.isLatest, isLatest) ||
                other.isLatest == isLatest) &&
            (identical(other.isExpired, isExpired) ||
                other.isExpired == isExpired) &&
            (identical(other.isExpiringSoon, isExpiringSoon) ||
                other.isExpiringSoon == isExpiringSoon) &&
            (identical(other.daysRemaining, daysRemaining) ||
                other.daysRemaining == daysRemaining) &&
            (identical(other.hasFile, hasFile) || other.hasFile == hasFile));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    driverId,
    documentType,
    documentNumber,
    verificationStatus,
    rejectionReason,
    expiryDate,
    uploadedAt,
    isLatest,
    isExpired,
    isExpiringSoon,
    daysRemaining,
    hasFile,
  );

  /// Create a copy of DriverDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverDocumentModelImplCopyWith<_$DriverDocumentModelImpl> get copyWith =>
      __$$DriverDocumentModelImplCopyWithImpl<_$DriverDocumentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverDocumentModelImplToJson(this);
  }
}

abstract class _DriverDocumentModel implements DriverDocumentModel {
  const factory _DriverDocumentModel({
    required final String id,
    final String? driverId,
    required final String documentType,
    final String? documentNumber,
    final String verificationStatus,
    final String? rejectionReason,
    final String? expiryDate,
    required final String uploadedAt,
    final bool isLatest,
    final bool isExpired,
    final bool isExpiringSoon,
    final int daysRemaining,
    final bool hasFile,
  }) = _$DriverDocumentModelImpl;

  factory _DriverDocumentModel.fromJson(Map<String, dynamic> json) =
      _$DriverDocumentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get driverId;
  @override
  String get documentType;
  @override
  String? get documentNumber;
  @override
  String get verificationStatus;
  @override
  String? get rejectionReason;
  @override
  String? get expiryDate;
  @override
  String get uploadedAt;
  @override
  bool get isLatest;
  @override
  bool get isExpired;
  @override
  bool get isExpiringSoon;
  @override
  int get daysRemaining;
  @override
  bool get hasFile;

  /// Create a copy of DriverDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverDocumentModelImplCopyWith<_$DriverDocumentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DriverInvitationModel _$DriverInvitationModelFromJson(
  Map<String, dynamic> json,
) {
  return _DriverInvitationModel.fromJson(json);
}

/// @nodoc
mixin _$DriverInvitationModel {
  String get id => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  String? get partnerName => throw _privateConstructorUsedError;
  String? get partnerBusinessName => throw _privateConstructorUsedError;
  String get invitedMobile => throw _privateConstructorUsedError;
  String? get driverName => throw _privateConstructorUsedError;
  String? get driverUserId => throw _privateConstructorUsedError;
  String get invitationStatus => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String get expiresAt => throw _privateConstructorUsedError;
  String? get respondedAt => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get revokedAt => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  bool get isExpired => throw _privateConstructorUsedError;
  String? get invitationToken => throw _privateConstructorUsedError;

  /// Serializes this DriverInvitationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverInvitationModelCopyWith<DriverInvitationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverInvitationModelCopyWith<$Res> {
  factory $DriverInvitationModelCopyWith(
    DriverInvitationModel value,
    $Res Function(DriverInvitationModel) then,
  ) = _$DriverInvitationModelCopyWithImpl<$Res, DriverInvitationModel>;
  @useResult
  $Res call({
    String id,
    String partnerId,
    String? partnerName,
    String? partnerBusinessName,
    String invitedMobile,
    String? driverName,
    String? driverUserId,
    String invitationStatus,
    String? notes,
    String expiresAt,
    String? respondedAt,
    String? rejectionReason,
    String? revokedAt,
    String? createdAt,
    bool isExpired,
    String? invitationToken,
  });
}

/// @nodoc
class _$DriverInvitationModelCopyWithImpl<
  $Res,
  $Val extends DriverInvitationModel
>
    implements $DriverInvitationModelCopyWith<$Res> {
  _$DriverInvitationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = null,
    Object? partnerName = freezed,
    Object? partnerBusinessName = freezed,
    Object? invitedMobile = null,
    Object? driverName = freezed,
    Object? driverUserId = freezed,
    Object? invitationStatus = null,
    Object? notes = freezed,
    Object? expiresAt = null,
    Object? respondedAt = freezed,
    Object? rejectionReason = freezed,
    Object? revokedAt = freezed,
    Object? createdAt = freezed,
    Object? isExpired = null,
    Object? invitationToken = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerName: freezed == partnerName
                ? _value.partnerName
                : partnerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            partnerBusinessName: freezed == partnerBusinessName
                ? _value.partnerBusinessName
                : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            invitedMobile: null == invitedMobile
                ? _value.invitedMobile
                : invitedMobile // ignore: cast_nullable_to_non_nullable
                      as String,
            driverName: freezed == driverName
                ? _value.driverName
                : driverName // ignore: cast_nullable_to_non_nullable
                      as String?,
            driverUserId: freezed == driverUserId
                ? _value.driverUserId
                : driverUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            invitationStatus: null == invitationStatus
                ? _value.invitationStatus
                : invitationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiresAt: null == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as String,
            respondedAt: freezed == respondedAt
                ? _value.respondedAt
                : respondedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            revokedAt: freezed == revokedAt
                ? _value.revokedAt
                : revokedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            isExpired: null == isExpired
                ? _value.isExpired
                : isExpired // ignore: cast_nullable_to_non_nullable
                      as bool,
            invitationToken: freezed == invitationToken
                ? _value.invitationToken
                : invitationToken // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DriverInvitationModelImplCopyWith<$Res>
    implements $DriverInvitationModelCopyWith<$Res> {
  factory _$$DriverInvitationModelImplCopyWith(
    _$DriverInvitationModelImpl value,
    $Res Function(_$DriverInvitationModelImpl) then,
  ) = __$$DriverInvitationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String partnerId,
    String? partnerName,
    String? partnerBusinessName,
    String invitedMobile,
    String? driverName,
    String? driverUserId,
    String invitationStatus,
    String? notes,
    String expiresAt,
    String? respondedAt,
    String? rejectionReason,
    String? revokedAt,
    String? createdAt,
    bool isExpired,
    String? invitationToken,
  });
}

/// @nodoc
class __$$DriverInvitationModelImplCopyWithImpl<$Res>
    extends
        _$DriverInvitationModelCopyWithImpl<$Res, _$DriverInvitationModelImpl>
    implements _$$DriverInvitationModelImplCopyWith<$Res> {
  __$$DriverInvitationModelImplCopyWithImpl(
    _$DriverInvitationModelImpl _value,
    $Res Function(_$DriverInvitationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = null,
    Object? partnerName = freezed,
    Object? partnerBusinessName = freezed,
    Object? invitedMobile = null,
    Object? driverName = freezed,
    Object? driverUserId = freezed,
    Object? invitationStatus = null,
    Object? notes = freezed,
    Object? expiresAt = null,
    Object? respondedAt = freezed,
    Object? rejectionReason = freezed,
    Object? revokedAt = freezed,
    Object? createdAt = freezed,
    Object? isExpired = null,
    Object? invitationToken = freezed,
  }) {
    return _then(
      _$DriverInvitationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerName: freezed == partnerName
            ? _value.partnerName
            : partnerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        partnerBusinessName: freezed == partnerBusinessName
            ? _value.partnerBusinessName
            : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        invitedMobile: null == invitedMobile
            ? _value.invitedMobile
            : invitedMobile // ignore: cast_nullable_to_non_nullable
                  as String,
        driverName: freezed == driverName
            ? _value.driverName
            : driverName // ignore: cast_nullable_to_non_nullable
                  as String?,
        driverUserId: freezed == driverUserId
            ? _value.driverUserId
            : driverUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        invitationStatus: null == invitationStatus
            ? _value.invitationStatus
            : invitationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresAt: null == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as String,
        respondedAt: freezed == respondedAt
            ? _value.respondedAt
            : respondedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        revokedAt: freezed == revokedAt
            ? _value.revokedAt
            : revokedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        isExpired: null == isExpired
            ? _value.isExpired
            : isExpired // ignore: cast_nullable_to_non_nullable
                  as bool,
        invitationToken: freezed == invitationToken
            ? _value.invitationToken
            : invitationToken // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverInvitationModelImpl implements _DriverInvitationModel {
  const _$DriverInvitationModelImpl({
    required this.id,
    required this.partnerId,
    this.partnerName,
    this.partnerBusinessName,
    required this.invitedMobile,
    this.driverName,
    this.driverUserId,
    this.invitationStatus = 'PENDING',
    this.notes,
    required this.expiresAt,
    this.respondedAt,
    this.rejectionReason,
    this.revokedAt,
    this.createdAt,
    this.isExpired = false,
    this.invitationToken,
  });

  factory _$DriverInvitationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverInvitationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String partnerId;
  @override
  final String? partnerName;
  @override
  final String? partnerBusinessName;
  @override
  final String invitedMobile;
  @override
  final String? driverName;
  @override
  final String? driverUserId;
  @override
  @JsonKey()
  final String invitationStatus;
  @override
  final String? notes;
  @override
  final String expiresAt;
  @override
  final String? respondedAt;
  @override
  final String? rejectionReason;
  @override
  final String? revokedAt;
  @override
  final String? createdAt;
  @override
  @JsonKey()
  final bool isExpired;
  @override
  final String? invitationToken;

  @override
  String toString() {
    return 'DriverInvitationModel(id: $id, partnerId: $partnerId, partnerName: $partnerName, partnerBusinessName: $partnerBusinessName, invitedMobile: $invitedMobile, driverName: $driverName, driverUserId: $driverUserId, invitationStatus: $invitationStatus, notes: $notes, expiresAt: $expiresAt, respondedAt: $respondedAt, rejectionReason: $rejectionReason, revokedAt: $revokedAt, createdAt: $createdAt, isExpired: $isExpired, invitationToken: $invitationToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverInvitationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.partnerName, partnerName) ||
                other.partnerName == partnerName) &&
            (identical(other.partnerBusinessName, partnerBusinessName) ||
                other.partnerBusinessName == partnerBusinessName) &&
            (identical(other.invitedMobile, invitedMobile) ||
                other.invitedMobile == invitedMobile) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.driverUserId, driverUserId) ||
                other.driverUserId == driverUserId) &&
            (identical(other.invitationStatus, invitationStatus) ||
                other.invitationStatus == invitationStatus) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.respondedAt, respondedAt) ||
                other.respondedAt == respondedAt) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.revokedAt, revokedAt) ||
                other.revokedAt == revokedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isExpired, isExpired) ||
                other.isExpired == isExpired) &&
            (identical(other.invitationToken, invitationToken) ||
                other.invitationToken == invitationToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    partnerName,
    partnerBusinessName,
    invitedMobile,
    driverName,
    driverUserId,
    invitationStatus,
    notes,
    expiresAt,
    respondedAt,
    rejectionReason,
    revokedAt,
    createdAt,
    isExpired,
    invitationToken,
  );

  /// Create a copy of DriverInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverInvitationModelImplCopyWith<_$DriverInvitationModelImpl>
  get copyWith =>
      __$$DriverInvitationModelImplCopyWithImpl<_$DriverInvitationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverInvitationModelImplToJson(this);
  }
}

abstract class _DriverInvitationModel implements DriverInvitationModel {
  const factory _DriverInvitationModel({
    required final String id,
    required final String partnerId,
    final String? partnerName,
    final String? partnerBusinessName,
    required final String invitedMobile,
    final String? driverName,
    final String? driverUserId,
    final String invitationStatus,
    final String? notes,
    required final String expiresAt,
    final String? respondedAt,
    final String? rejectionReason,
    final String? revokedAt,
    final String? createdAt,
    final bool isExpired,
    final String? invitationToken,
  }) = _$DriverInvitationModelImpl;

  factory _DriverInvitationModel.fromJson(Map<String, dynamic> json) =
      _$DriverInvitationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get partnerId;
  @override
  String? get partnerName;
  @override
  String? get partnerBusinessName;
  @override
  String get invitedMobile;
  @override
  String? get driverName;
  @override
  String? get driverUserId;
  @override
  String get invitationStatus;
  @override
  String? get notes;
  @override
  String get expiresAt;
  @override
  String? get respondedAt;
  @override
  String? get rejectionReason;
  @override
  String? get revokedAt;
  @override
  String? get createdAt;
  @override
  bool get isExpired;
  @override
  String? get invitationToken;

  /// Create a copy of DriverInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverInvitationModelImplCopyWith<_$DriverInvitationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

DriverAffiliationModel _$DriverAffiliationModelFromJson(
  Map<String, dynamic> json,
) {
  return _DriverAffiliationModel.fromJson(json);
}

/// @nodoc
mixin _$DriverAffiliationModel {
  String get id => throw _privateConstructorUsedError;
  String get driverId => throw _privateConstructorUsedError;
  String? get driverName => throw _privateConstructorUsedError;
  String? get driverMobile => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  String? get partnerBusinessName => throw _privateConstructorUsedError;
  String? get partnerMobile => throw _privateConstructorUsedError;
  String? get invitationId => throw _privateConstructorUsedError;
  String get affiliationStatus => throw _privateConstructorUsedError;
  String get affiliatedAt => throw _privateConstructorUsedError;
  String? get terminatedAt => throw _privateConstructorUsedError;
  String? get terminationReason => throw _privateConstructorUsedError;

  /// Serializes this DriverAffiliationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverAffiliationModelCopyWith<DriverAffiliationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverAffiliationModelCopyWith<$Res> {
  factory $DriverAffiliationModelCopyWith(
    DriverAffiliationModel value,
    $Res Function(DriverAffiliationModel) then,
  ) = _$DriverAffiliationModelCopyWithImpl<$Res, DriverAffiliationModel>;
  @useResult
  $Res call({
    String id,
    String driverId,
    String? driverName,
    String? driverMobile,
    String partnerId,
    String? partnerBusinessName,
    String? partnerMobile,
    String? invitationId,
    String affiliationStatus,
    String affiliatedAt,
    String? terminatedAt,
    String? terminationReason,
  });
}

/// @nodoc
class _$DriverAffiliationModelCopyWithImpl<
  $Res,
  $Val extends DriverAffiliationModel
>
    implements $DriverAffiliationModelCopyWith<$Res> {
  _$DriverAffiliationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? driverName = freezed,
    Object? driverMobile = freezed,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? partnerMobile = freezed,
    Object? invitationId = freezed,
    Object? affiliationStatus = null,
    Object? affiliatedAt = null,
    Object? terminatedAt = freezed,
    Object? terminationReason = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            driverId: null == driverId
                ? _value.driverId
                : driverId // ignore: cast_nullable_to_non_nullable
                      as String,
            driverName: freezed == driverName
                ? _value.driverName
                : driverName // ignore: cast_nullable_to_non_nullable
                      as String?,
            driverMobile: freezed == driverMobile
                ? _value.driverMobile
                : driverMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerBusinessName: freezed == partnerBusinessName
                ? _value.partnerBusinessName
                : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            partnerMobile: freezed == partnerMobile
                ? _value.partnerMobile
                : partnerMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            invitationId: freezed == invitationId
                ? _value.invitationId
                : invitationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            affiliationStatus: null == affiliationStatus
                ? _value.affiliationStatus
                : affiliationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            affiliatedAt: null == affiliatedAt
                ? _value.affiliatedAt
                : affiliatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            terminatedAt: freezed == terminatedAt
                ? _value.terminatedAt
                : terminatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            terminationReason: freezed == terminationReason
                ? _value.terminationReason
                : terminationReason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DriverAffiliationModelImplCopyWith<$Res>
    implements $DriverAffiliationModelCopyWith<$Res> {
  factory _$$DriverAffiliationModelImplCopyWith(
    _$DriverAffiliationModelImpl value,
    $Res Function(_$DriverAffiliationModelImpl) then,
  ) = __$$DriverAffiliationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String driverId,
    String? driverName,
    String? driverMobile,
    String partnerId,
    String? partnerBusinessName,
    String? partnerMobile,
    String? invitationId,
    String affiliationStatus,
    String affiliatedAt,
    String? terminatedAt,
    String? terminationReason,
  });
}

/// @nodoc
class __$$DriverAffiliationModelImplCopyWithImpl<$Res>
    extends
        _$DriverAffiliationModelCopyWithImpl<$Res, _$DriverAffiliationModelImpl>
    implements _$$DriverAffiliationModelImplCopyWith<$Res> {
  __$$DriverAffiliationModelImplCopyWithImpl(
    _$DriverAffiliationModelImpl _value,
    $Res Function(_$DriverAffiliationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? driverName = freezed,
    Object? driverMobile = freezed,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? partnerMobile = freezed,
    Object? invitationId = freezed,
    Object? affiliationStatus = null,
    Object? affiliatedAt = null,
    Object? terminatedAt = freezed,
    Object? terminationReason = freezed,
  }) {
    return _then(
      _$DriverAffiliationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        driverId: null == driverId
            ? _value.driverId
            : driverId // ignore: cast_nullable_to_non_nullable
                  as String,
        driverName: freezed == driverName
            ? _value.driverName
            : driverName // ignore: cast_nullable_to_non_nullable
                  as String?,
        driverMobile: freezed == driverMobile
            ? _value.driverMobile
            : driverMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerBusinessName: freezed == partnerBusinessName
            ? _value.partnerBusinessName
            : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        partnerMobile: freezed == partnerMobile
            ? _value.partnerMobile
            : partnerMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        invitationId: freezed == invitationId
            ? _value.invitationId
            : invitationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        affiliationStatus: null == affiliationStatus
            ? _value.affiliationStatus
            : affiliationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        affiliatedAt: null == affiliatedAt
            ? _value.affiliatedAt
            : affiliatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        terminatedAt: freezed == terminatedAt
            ? _value.terminatedAt
            : terminatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        terminationReason: freezed == terminationReason
            ? _value.terminationReason
            : terminationReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverAffiliationModelImpl implements _DriverAffiliationModel {
  const _$DriverAffiliationModelImpl({
    required this.id,
    required this.driverId,
    this.driverName,
    this.driverMobile,
    required this.partnerId,
    this.partnerBusinessName,
    this.partnerMobile,
    this.invitationId,
    this.affiliationStatus = 'ACTIVE',
    required this.affiliatedAt,
    this.terminatedAt,
    this.terminationReason,
  });

  factory _$DriverAffiliationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverAffiliationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String driverId;
  @override
  final String? driverName;
  @override
  final String? driverMobile;
  @override
  final String partnerId;
  @override
  final String? partnerBusinessName;
  @override
  final String? partnerMobile;
  @override
  final String? invitationId;
  @override
  @JsonKey()
  final String affiliationStatus;
  @override
  final String affiliatedAt;
  @override
  final String? terminatedAt;
  @override
  final String? terminationReason;

  @override
  String toString() {
    return 'DriverAffiliationModel(id: $id, driverId: $driverId, driverName: $driverName, driverMobile: $driverMobile, partnerId: $partnerId, partnerBusinessName: $partnerBusinessName, partnerMobile: $partnerMobile, invitationId: $invitationId, affiliationStatus: $affiliationStatus, affiliatedAt: $affiliatedAt, terminatedAt: $terminatedAt, terminationReason: $terminationReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverAffiliationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.driverMobile, driverMobile) ||
                other.driverMobile == driverMobile) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.partnerBusinessName, partnerBusinessName) ||
                other.partnerBusinessName == partnerBusinessName) &&
            (identical(other.partnerMobile, partnerMobile) ||
                other.partnerMobile == partnerMobile) &&
            (identical(other.invitationId, invitationId) ||
                other.invitationId == invitationId) &&
            (identical(other.affiliationStatus, affiliationStatus) ||
                other.affiliationStatus == affiliationStatus) &&
            (identical(other.affiliatedAt, affiliatedAt) ||
                other.affiliatedAt == affiliatedAt) &&
            (identical(other.terminatedAt, terminatedAt) ||
                other.terminatedAt == terminatedAt) &&
            (identical(other.terminationReason, terminationReason) ||
                other.terminationReason == terminationReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    driverId,
    driverName,
    driverMobile,
    partnerId,
    partnerBusinessName,
    partnerMobile,
    invitationId,
    affiliationStatus,
    affiliatedAt,
    terminatedAt,
    terminationReason,
  );

  /// Create a copy of DriverAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverAffiliationModelImplCopyWith<_$DriverAffiliationModelImpl>
  get copyWith =>
      __$$DriverAffiliationModelImplCopyWithImpl<_$DriverAffiliationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverAffiliationModelImplToJson(this);
  }
}

abstract class _DriverAffiliationModel implements DriverAffiliationModel {
  const factory _DriverAffiliationModel({
    required final String id,
    required final String driverId,
    final String? driverName,
    final String? driverMobile,
    required final String partnerId,
    final String? partnerBusinessName,
    final String? partnerMobile,
    final String? invitationId,
    final String affiliationStatus,
    required final String affiliatedAt,
    final String? terminatedAt,
    final String? terminationReason,
  }) = _$DriverAffiliationModelImpl;

  factory _DriverAffiliationModel.fromJson(Map<String, dynamic> json) =
      _$DriverAffiliationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get driverId;
  @override
  String? get driverName;
  @override
  String? get driverMobile;
  @override
  String get partnerId;
  @override
  String? get partnerBusinessName;
  @override
  String? get partnerMobile;
  @override
  String? get invitationId;
  @override
  String get affiliationStatus;
  @override
  String get affiliatedAt;
  @override
  String? get terminatedAt;
  @override
  String? get terminationReason;

  /// Create a copy of DriverAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverAffiliationModelImplCopyWith<_$DriverAffiliationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

DriverAssignmentModel _$DriverAssignmentModelFromJson(
  Map<String, dynamic> json,
) {
  return _DriverAssignmentModel.fromJson(json);
}

/// @nodoc
mixin _$DriverAssignmentModel {
  String get id => throw _privateConstructorUsedError;
  String get driverId => throw _privateConstructorUsedError;
  String? get driverName => throw _privateConstructorUsedError;
  String? get driverMobile => throw _privateConstructorUsedError;
  String get vehicleId => throw _privateConstructorUsedError;
  String? get registrationNumber => throw _privateConstructorUsedError;
  String? get vehicleTypeCode => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  String? get partnerBusinessName => throw _privateConstructorUsedError;
  String get assignmentStatus => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String? get endTime => throw _privateConstructorUsedError;
  String? get actualStartTime => throw _privateConstructorUsedError;
  String? get actualEndTime => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get cancellationReason => throw _privateConstructorUsedError;
  String? get cancelledBy => throw _privateConstructorUsedError;
  String? get cancelledAt => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this DriverAssignmentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverAssignmentModelCopyWith<DriverAssignmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverAssignmentModelCopyWith<$Res> {
  factory $DriverAssignmentModelCopyWith(
    DriverAssignmentModel value,
    $Res Function(DriverAssignmentModel) then,
  ) = _$DriverAssignmentModelCopyWithImpl<$Res, DriverAssignmentModel>;
  @useResult
  $Res call({
    String id,
    String driverId,
    String? driverName,
    String? driverMobile,
    String vehicleId,
    String? registrationNumber,
    String? vehicleTypeCode,
    String partnerId,
    String? partnerBusinessName,
    String assignmentStatus,
    String startTime,
    String? endTime,
    String? actualStartTime,
    String? actualEndTime,
    String? notes,
    String? cancellationReason,
    String? cancelledBy,
    String? cancelledAt,
    String createdAt,
    String updatedAt,
  });
}

/// @nodoc
class _$DriverAssignmentModelCopyWithImpl<
  $Res,
  $Val extends DriverAssignmentModel
>
    implements $DriverAssignmentModelCopyWith<$Res> {
  _$DriverAssignmentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? driverName = freezed,
    Object? driverMobile = freezed,
    Object? vehicleId = null,
    Object? registrationNumber = freezed,
    Object? vehicleTypeCode = freezed,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? assignmentStatus = null,
    Object? startTime = null,
    Object? endTime = freezed,
    Object? actualStartTime = freezed,
    Object? actualEndTime = freezed,
    Object? notes = freezed,
    Object? cancellationReason = freezed,
    Object? cancelledBy = freezed,
    Object? cancelledAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            driverId: null == driverId
                ? _value.driverId
                : driverId // ignore: cast_nullable_to_non_nullable
                      as String,
            driverName: freezed == driverName
                ? _value.driverName
                : driverName // ignore: cast_nullable_to_non_nullable
                      as String?,
            driverMobile: freezed == driverMobile
                ? _value.driverMobile
                : driverMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            vehicleId: null == vehicleId
                ? _value.vehicleId
                : vehicleId // ignore: cast_nullable_to_non_nullable
                      as String,
            registrationNumber: freezed == registrationNumber
                ? _value.registrationNumber
                : registrationNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            vehicleTypeCode: freezed == vehicleTypeCode
                ? _value.vehicleTypeCode
                : vehicleTypeCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerBusinessName: freezed == partnerBusinessName
                ? _value.partnerBusinessName
                : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignmentStatus: null == assignmentStatus
                ? _value.assignmentStatus
                : assignmentStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as String,
            endTime: freezed == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            actualStartTime: freezed == actualStartTime
                ? _value.actualStartTime
                : actualStartTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            actualEndTime: freezed == actualEndTime
                ? _value.actualEndTime
                : actualEndTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancellationReason: freezed == cancellationReason
                ? _value.cancellationReason
                : cancellationReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancelledBy: freezed == cancelledBy
                ? _value.cancelledBy
                : cancelledBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DriverAssignmentModelImplCopyWith<$Res>
    implements $DriverAssignmentModelCopyWith<$Res> {
  factory _$$DriverAssignmentModelImplCopyWith(
    _$DriverAssignmentModelImpl value,
    $Res Function(_$DriverAssignmentModelImpl) then,
  ) = __$$DriverAssignmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String driverId,
    String? driverName,
    String? driverMobile,
    String vehicleId,
    String? registrationNumber,
    String? vehicleTypeCode,
    String partnerId,
    String? partnerBusinessName,
    String assignmentStatus,
    String startTime,
    String? endTime,
    String? actualStartTime,
    String? actualEndTime,
    String? notes,
    String? cancellationReason,
    String? cancelledBy,
    String? cancelledAt,
    String createdAt,
    String updatedAt,
  });
}

/// @nodoc
class __$$DriverAssignmentModelImplCopyWithImpl<$Res>
    extends
        _$DriverAssignmentModelCopyWithImpl<$Res, _$DriverAssignmentModelImpl>
    implements _$$DriverAssignmentModelImplCopyWith<$Res> {
  __$$DriverAssignmentModelImplCopyWithImpl(
    _$DriverAssignmentModelImpl _value,
    $Res Function(_$DriverAssignmentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? driverName = freezed,
    Object? driverMobile = freezed,
    Object? vehicleId = null,
    Object? registrationNumber = freezed,
    Object? vehicleTypeCode = freezed,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? assignmentStatus = null,
    Object? startTime = null,
    Object? endTime = freezed,
    Object? actualStartTime = freezed,
    Object? actualEndTime = freezed,
    Object? notes = freezed,
    Object? cancellationReason = freezed,
    Object? cancelledBy = freezed,
    Object? cancelledAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$DriverAssignmentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        driverId: null == driverId
            ? _value.driverId
            : driverId // ignore: cast_nullable_to_non_nullable
                  as String,
        driverName: freezed == driverName
            ? _value.driverName
            : driverName // ignore: cast_nullable_to_non_nullable
                  as String?,
        driverMobile: freezed == driverMobile
            ? _value.driverMobile
            : driverMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleId: null == vehicleId
            ? _value.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        registrationNumber: freezed == registrationNumber
            ? _value.registrationNumber
            : registrationNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        vehicleTypeCode: freezed == vehicleTypeCode
            ? _value.vehicleTypeCode
            : vehicleTypeCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerBusinessName: freezed == partnerBusinessName
            ? _value.partnerBusinessName
            : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignmentStatus: null == assignmentStatus
            ? _value.assignmentStatus
            : assignmentStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        endTime: freezed == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        actualStartTime: freezed == actualStartTime
            ? _value.actualStartTime
            : actualStartTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        actualEndTime: freezed == actualEndTime
            ? _value.actualEndTime
            : actualEndTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancellationReason: freezed == cancellationReason
            ? _value.cancellationReason
            : cancellationReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelledBy: freezed == cancelledBy
            ? _value.cancelledBy
            : cancelledBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverAssignmentModelImpl implements _DriverAssignmentModel {
  const _$DriverAssignmentModelImpl({
    required this.id,
    required this.driverId,
    this.driverName,
    this.driverMobile,
    required this.vehicleId,
    this.registrationNumber,
    this.vehicleTypeCode,
    required this.partnerId,
    this.partnerBusinessName,
    required this.assignmentStatus,
    required this.startTime,
    this.endTime,
    this.actualStartTime,
    this.actualEndTime,
    this.notes,
    this.cancellationReason,
    this.cancelledBy,
    this.cancelledAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$DriverAssignmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverAssignmentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String driverId;
  @override
  final String? driverName;
  @override
  final String? driverMobile;
  @override
  final String vehicleId;
  @override
  final String? registrationNumber;
  @override
  final String? vehicleTypeCode;
  @override
  final String partnerId;
  @override
  final String? partnerBusinessName;
  @override
  final String assignmentStatus;
  @override
  final String startTime;
  @override
  final String? endTime;
  @override
  final String? actualStartTime;
  @override
  final String? actualEndTime;
  @override
  final String? notes;
  @override
  final String? cancellationReason;
  @override
  final String? cancelledBy;
  @override
  final String? cancelledAt;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  @override
  String toString() {
    return 'DriverAssignmentModel(id: $id, driverId: $driverId, driverName: $driverName, driverMobile: $driverMobile, vehicleId: $vehicleId, registrationNumber: $registrationNumber, vehicleTypeCode: $vehicleTypeCode, partnerId: $partnerId, partnerBusinessName: $partnerBusinessName, assignmentStatus: $assignmentStatus, startTime: $startTime, endTime: $endTime, actualStartTime: $actualStartTime, actualEndTime: $actualEndTime, notes: $notes, cancellationReason: $cancellationReason, cancelledBy: $cancelledBy, cancelledAt: $cancelledAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverAssignmentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.driverMobile, driverMobile) ||
                other.driverMobile == driverMobile) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.vehicleTypeCode, vehicleTypeCode) ||
                other.vehicleTypeCode == vehicleTypeCode) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.partnerBusinessName, partnerBusinessName) ||
                other.partnerBusinessName == partnerBusinessName) &&
            (identical(other.assignmentStatus, assignmentStatus) ||
                other.assignmentStatus == assignmentStatus) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.actualStartTime, actualStartTime) ||
                other.actualStartTime == actualStartTime) &&
            (identical(other.actualEndTime, actualEndTime) ||
                other.actualEndTime == actualEndTime) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.cancelledBy, cancelledBy) ||
                other.cancelledBy == cancelledBy) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    driverId,
    driverName,
    driverMobile,
    vehicleId,
    registrationNumber,
    vehicleTypeCode,
    partnerId,
    partnerBusinessName,
    assignmentStatus,
    startTime,
    endTime,
    actualStartTime,
    actualEndTime,
    notes,
    cancellationReason,
    cancelledBy,
    cancelledAt,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of DriverAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverAssignmentModelImplCopyWith<_$DriverAssignmentModelImpl>
  get copyWith =>
      __$$DriverAssignmentModelImplCopyWithImpl<_$DriverAssignmentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverAssignmentModelImplToJson(this);
  }
}

abstract class _DriverAssignmentModel implements DriverAssignmentModel {
  const factory _DriverAssignmentModel({
    required final String id,
    required final String driverId,
    final String? driverName,
    final String? driverMobile,
    required final String vehicleId,
    final String? registrationNumber,
    final String? vehicleTypeCode,
    required final String partnerId,
    final String? partnerBusinessName,
    required final String assignmentStatus,
    required final String startTime,
    final String? endTime,
    final String? actualStartTime,
    final String? actualEndTime,
    final String? notes,
    final String? cancellationReason,
    final String? cancelledBy,
    final String? cancelledAt,
    required final String createdAt,
    required final String updatedAt,
  }) = _$DriverAssignmentModelImpl;

  factory _DriverAssignmentModel.fromJson(Map<String, dynamic> json) =
      _$DriverAssignmentModelImpl.fromJson;

  @override
  String get id;
  @override
  String get driverId;
  @override
  String? get driverName;
  @override
  String? get driverMobile;
  @override
  String get vehicleId;
  @override
  String? get registrationNumber;
  @override
  String? get vehicleTypeCode;
  @override
  String get partnerId;
  @override
  String? get partnerBusinessName;
  @override
  String get assignmentStatus;
  @override
  String get startTime;
  @override
  String? get endTime;
  @override
  String? get actualStartTime;
  @override
  String? get actualEndTime;
  @override
  String? get notes;
  @override
  String? get cancellationReason;
  @override
  String? get cancelledBy;
  @override
  String? get cancelledAt;
  @override
  String get createdAt;
  @override
  String get updatedAt;

  /// Create a copy of DriverAssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverAssignmentModelImplCopyWith<_$DriverAssignmentModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

DriverAvailabilityModel _$DriverAvailabilityModelFromJson(
  Map<String, dynamic> json,
) {
  return _DriverAvailabilityModel.fromJson(json);
}

/// @nodoc
mixin _$DriverAvailabilityModel {
  String get driverId => throw _privateConstructorUsedError;
  bool get isOnline => throw _privateConstructorUsedError;
  bool get isBusy => throw _privateConstructorUsedError;
  String? get currentAssignmentId => throw _privateConstructorUsedError;
  String get lastHeartbeatAt => throw _privateConstructorUsedError;

  /// Serializes this DriverAvailabilityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverAvailabilityModelCopyWith<DriverAvailabilityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverAvailabilityModelCopyWith<$Res> {
  factory $DriverAvailabilityModelCopyWith(
    DriverAvailabilityModel value,
    $Res Function(DriverAvailabilityModel) then,
  ) = _$DriverAvailabilityModelCopyWithImpl<$Res, DriverAvailabilityModel>;
  @useResult
  $Res call({
    String driverId,
    bool isOnline,
    bool isBusy,
    String? currentAssignmentId,
    String lastHeartbeatAt,
  });
}

/// @nodoc
class _$DriverAvailabilityModelCopyWithImpl<
  $Res,
  $Val extends DriverAvailabilityModel
>
    implements $DriverAvailabilityModelCopyWith<$Res> {
  _$DriverAvailabilityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? driverId = null,
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentAssignmentId = freezed,
    Object? lastHeartbeatAt = null,
  }) {
    return _then(
      _value.copyWith(
            driverId: null == driverId
                ? _value.driverId
                : driverId // ignore: cast_nullable_to_non_nullable
                      as String,
            isOnline: null == isOnline
                ? _value.isOnline
                : isOnline // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBusy: null == isBusy
                ? _value.isBusy
                : isBusy // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentAssignmentId: freezed == currentAssignmentId
                ? _value.currentAssignmentId
                : currentAssignmentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastHeartbeatAt: null == lastHeartbeatAt
                ? _value.lastHeartbeatAt
                : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DriverAvailabilityModelImplCopyWith<$Res>
    implements $DriverAvailabilityModelCopyWith<$Res> {
  factory _$$DriverAvailabilityModelImplCopyWith(
    _$DriverAvailabilityModelImpl value,
    $Res Function(_$DriverAvailabilityModelImpl) then,
  ) = __$$DriverAvailabilityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String driverId,
    bool isOnline,
    bool isBusy,
    String? currentAssignmentId,
    String lastHeartbeatAt,
  });
}

/// @nodoc
class __$$DriverAvailabilityModelImplCopyWithImpl<$Res>
    extends
        _$DriverAvailabilityModelCopyWithImpl<
          $Res,
          _$DriverAvailabilityModelImpl
        >
    implements _$$DriverAvailabilityModelImplCopyWith<$Res> {
  __$$DriverAvailabilityModelImplCopyWithImpl(
    _$DriverAvailabilityModelImpl _value,
    $Res Function(_$DriverAvailabilityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DriverAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? driverId = null,
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentAssignmentId = freezed,
    Object? lastHeartbeatAt = null,
  }) {
    return _then(
      _$DriverAvailabilityModelImpl(
        driverId: null == driverId
            ? _value.driverId
            : driverId // ignore: cast_nullable_to_non_nullable
                  as String,
        isOnline: null == isOnline
            ? _value.isOnline
            : isOnline // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBusy: null == isBusy
            ? _value.isBusy
            : isBusy // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentAssignmentId: freezed == currentAssignmentId
            ? _value.currentAssignmentId
            : currentAssignmentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastHeartbeatAt: null == lastHeartbeatAt
            ? _value.lastHeartbeatAt
            : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverAvailabilityModelImpl implements _DriverAvailabilityModel {
  const _$DriverAvailabilityModelImpl({
    required this.driverId,
    this.isOnline = false,
    this.isBusy = false,
    this.currentAssignmentId,
    required this.lastHeartbeatAt,
  });

  factory _$DriverAvailabilityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverAvailabilityModelImplFromJson(json);

  @override
  final String driverId;
  @override
  @JsonKey()
  final bool isOnline;
  @override
  @JsonKey()
  final bool isBusy;
  @override
  final String? currentAssignmentId;
  @override
  final String lastHeartbeatAt;

  @override
  String toString() {
    return 'DriverAvailabilityModel(driverId: $driverId, isOnline: $isOnline, isBusy: $isBusy, currentAssignmentId: $currentAssignmentId, lastHeartbeatAt: $lastHeartbeatAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverAvailabilityModelImpl &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.isBusy, isBusy) || other.isBusy == isBusy) &&
            (identical(other.currentAssignmentId, currentAssignmentId) ||
                other.currentAssignmentId == currentAssignmentId) &&
            (identical(other.lastHeartbeatAt, lastHeartbeatAt) ||
                other.lastHeartbeatAt == lastHeartbeatAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    driverId,
    isOnline,
    isBusy,
    currentAssignmentId,
    lastHeartbeatAt,
  );

  /// Create a copy of DriverAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverAvailabilityModelImplCopyWith<_$DriverAvailabilityModelImpl>
  get copyWith =>
      __$$DriverAvailabilityModelImplCopyWithImpl<
        _$DriverAvailabilityModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverAvailabilityModelImplToJson(this);
  }
}

abstract class _DriverAvailabilityModel implements DriverAvailabilityModel {
  const factory _DriverAvailabilityModel({
    required final String driverId,
    final bool isOnline,
    final bool isBusy,
    final String? currentAssignmentId,
    required final String lastHeartbeatAt,
  }) = _$DriverAvailabilityModelImpl;

  factory _DriverAvailabilityModel.fromJson(Map<String, dynamic> json) =
      _$DriverAvailabilityModelImpl.fromJson;

  @override
  String get driverId;
  @override
  bool get isOnline;
  @override
  bool get isBusy;
  @override
  String? get currentAssignmentId;
  @override
  String get lastHeartbeatAt;

  /// Create a copy of DriverAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverAvailabilityModelImplCopyWith<_$DriverAvailabilityModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WorkerKycCompliance _$WorkerKycComplianceFromJson(Map<String, dynamic> json) {
  return _WorkerKycCompliance.fromJson(json);
}

/// @nodoc
mixin _$WorkerKycCompliance {
  bool get isValid => throw _privateConstructorUsedError;
  List<String> get missingDocuments => throw _privateConstructorUsedError;
  List<String> get unverifiedDocuments => throw _privateConstructorUsedError;
  List<String> get expiredDocuments => throw _privateConstructorUsedError;
  List<String> get expiringSoonDocuments => throw _privateConstructorUsedError;
  List<String> get missingSkills => throw _privateConstructorUsedError;
  List<String> get unverifiedSkills => throw _privateConstructorUsedError;
  List<String> get reasons => throw _privateConstructorUsedError;

  /// Serializes this WorkerKycCompliance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerKycComplianceCopyWith<WorkerKycCompliance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerKycComplianceCopyWith<$Res> {
  factory $WorkerKycComplianceCopyWith(
    WorkerKycCompliance value,
    $Res Function(WorkerKycCompliance) then,
  ) = _$WorkerKycComplianceCopyWithImpl<$Res, WorkerKycCompliance>;
  @useResult
  $Res call({
    bool isValid,
    List<String> missingDocuments,
    List<String> unverifiedDocuments,
    List<String> expiredDocuments,
    List<String> expiringSoonDocuments,
    List<String> missingSkills,
    List<String> unverifiedSkills,
    List<String> reasons,
  });
}

/// @nodoc
class _$WorkerKycComplianceCopyWithImpl<$Res, $Val extends WorkerKycCompliance>
    implements $WorkerKycComplianceCopyWith<$Res> {
  _$WorkerKycComplianceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = null,
    Object? missingDocuments = null,
    Object? unverifiedDocuments = null,
    Object? expiredDocuments = null,
    Object? expiringSoonDocuments = null,
    Object? missingSkills = null,
    Object? unverifiedSkills = null,
    Object? reasons = null,
  }) {
    return _then(
      _value.copyWith(
            isValid: null == isValid
                ? _value.isValid
                : isValid // ignore: cast_nullable_to_non_nullable
                      as bool,
            missingDocuments: null == missingDocuments
                ? _value.missingDocuments
                : missingDocuments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            unverifiedDocuments: null == unverifiedDocuments
                ? _value.unverifiedDocuments
                : unverifiedDocuments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            expiredDocuments: null == expiredDocuments
                ? _value.expiredDocuments
                : expiredDocuments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            expiringSoonDocuments: null == expiringSoonDocuments
                ? _value.expiringSoonDocuments
                : expiringSoonDocuments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            missingSkills: null == missingSkills
                ? _value.missingSkills
                : missingSkills // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            unverifiedSkills: null == unverifiedSkills
                ? _value.unverifiedSkills
                : unverifiedSkills // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            reasons: null == reasons
                ? _value.reasons
                : reasons // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkerKycComplianceImplCopyWith<$Res>
    implements $WorkerKycComplianceCopyWith<$Res> {
  factory _$$WorkerKycComplianceImplCopyWith(
    _$WorkerKycComplianceImpl value,
    $Res Function(_$WorkerKycComplianceImpl) then,
  ) = __$$WorkerKycComplianceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isValid,
    List<String> missingDocuments,
    List<String> unverifiedDocuments,
    List<String> expiredDocuments,
    List<String> expiringSoonDocuments,
    List<String> missingSkills,
    List<String> unverifiedSkills,
    List<String> reasons,
  });
}

/// @nodoc
class __$$WorkerKycComplianceImplCopyWithImpl<$Res>
    extends _$WorkerKycComplianceCopyWithImpl<$Res, _$WorkerKycComplianceImpl>
    implements _$$WorkerKycComplianceImplCopyWith<$Res> {
  __$$WorkerKycComplianceImplCopyWithImpl(
    _$WorkerKycComplianceImpl _value,
    $Res Function(_$WorkerKycComplianceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = null,
    Object? missingDocuments = null,
    Object? unverifiedDocuments = null,
    Object? expiredDocuments = null,
    Object? expiringSoonDocuments = null,
    Object? missingSkills = null,
    Object? unverifiedSkills = null,
    Object? reasons = null,
  }) {
    return _then(
      _$WorkerKycComplianceImpl(
        isValid: null == isValid
            ? _value.isValid
            : isValid // ignore: cast_nullable_to_non_nullable
                  as bool,
        missingDocuments: null == missingDocuments
            ? _value._missingDocuments
            : missingDocuments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        unverifiedDocuments: null == unverifiedDocuments
            ? _value._unverifiedDocuments
            : unverifiedDocuments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        expiredDocuments: null == expiredDocuments
            ? _value._expiredDocuments
            : expiredDocuments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        expiringSoonDocuments: null == expiringSoonDocuments
            ? _value._expiringSoonDocuments
            : expiringSoonDocuments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        missingSkills: null == missingSkills
            ? _value._missingSkills
            : missingSkills // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        unverifiedSkills: null == unverifiedSkills
            ? _value._unverifiedSkills
            : unverifiedSkills // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        reasons: null == reasons
            ? _value._reasons
            : reasons // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerKycComplianceImpl implements _WorkerKycCompliance {
  const _$WorkerKycComplianceImpl({
    this.isValid = false,
    final List<String> missingDocuments = const <String>[],
    final List<String> unverifiedDocuments = const <String>[],
    final List<String> expiredDocuments = const <String>[],
    final List<String> expiringSoonDocuments = const <String>[],
    final List<String> missingSkills = const <String>[],
    final List<String> unverifiedSkills = const <String>[],
    final List<String> reasons = const <String>[],
  }) : _missingDocuments = missingDocuments,
       _unverifiedDocuments = unverifiedDocuments,
       _expiredDocuments = expiredDocuments,
       _expiringSoonDocuments = expiringSoonDocuments,
       _missingSkills = missingSkills,
       _unverifiedSkills = unverifiedSkills,
       _reasons = reasons;

  factory _$WorkerKycComplianceImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerKycComplianceImplFromJson(json);

  @override
  @JsonKey()
  final bool isValid;
  final List<String> _missingDocuments;
  @override
  @JsonKey()
  List<String> get missingDocuments {
    if (_missingDocuments is EqualUnmodifiableListView)
      return _missingDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingDocuments);
  }

  final List<String> _unverifiedDocuments;
  @override
  @JsonKey()
  List<String> get unverifiedDocuments {
    if (_unverifiedDocuments is EqualUnmodifiableListView)
      return _unverifiedDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unverifiedDocuments);
  }

  final List<String> _expiredDocuments;
  @override
  @JsonKey()
  List<String> get expiredDocuments {
    if (_expiredDocuments is EqualUnmodifiableListView)
      return _expiredDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expiredDocuments);
  }

  final List<String> _expiringSoonDocuments;
  @override
  @JsonKey()
  List<String> get expiringSoonDocuments {
    if (_expiringSoonDocuments is EqualUnmodifiableListView)
      return _expiringSoonDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expiringSoonDocuments);
  }

  final List<String> _missingSkills;
  @override
  @JsonKey()
  List<String> get missingSkills {
    if (_missingSkills is EqualUnmodifiableListView) return _missingSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingSkills);
  }

  final List<String> _unverifiedSkills;
  @override
  @JsonKey()
  List<String> get unverifiedSkills {
    if (_unverifiedSkills is EqualUnmodifiableListView)
      return _unverifiedSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unverifiedSkills);
  }

  final List<String> _reasons;
  @override
  @JsonKey()
  List<String> get reasons {
    if (_reasons is EqualUnmodifiableListView) return _reasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reasons);
  }

  @override
  String toString() {
    return 'WorkerKycCompliance(isValid: $isValid, missingDocuments: $missingDocuments, unverifiedDocuments: $unverifiedDocuments, expiredDocuments: $expiredDocuments, expiringSoonDocuments: $expiringSoonDocuments, missingSkills: $missingSkills, unverifiedSkills: $unverifiedSkills, reasons: $reasons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerKycComplianceImpl &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            const DeepCollectionEquality().equals(
              other._missingDocuments,
              _missingDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._unverifiedDocuments,
              _unverifiedDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._expiredDocuments,
              _expiredDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._expiringSoonDocuments,
              _expiringSoonDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._missingSkills,
              _missingSkills,
            ) &&
            const DeepCollectionEquality().equals(
              other._unverifiedSkills,
              _unverifiedSkills,
            ) &&
            const DeepCollectionEquality().equals(other._reasons, _reasons));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isValid,
    const DeepCollectionEquality().hash(_missingDocuments),
    const DeepCollectionEquality().hash(_unverifiedDocuments),
    const DeepCollectionEquality().hash(_expiredDocuments),
    const DeepCollectionEquality().hash(_expiringSoonDocuments),
    const DeepCollectionEquality().hash(_missingSkills),
    const DeepCollectionEquality().hash(_unverifiedSkills),
    const DeepCollectionEquality().hash(_reasons),
  );

  /// Create a copy of WorkerKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerKycComplianceImplCopyWith<_$WorkerKycComplianceImpl> get copyWith =>
      __$$WorkerKycComplianceImplCopyWithImpl<_$WorkerKycComplianceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerKycComplianceImplToJson(this);
  }
}

abstract class _WorkerKycCompliance implements WorkerKycCompliance {
  const factory _WorkerKycCompliance({
    final bool isValid,
    final List<String> missingDocuments,
    final List<String> unverifiedDocuments,
    final List<String> expiredDocuments,
    final List<String> expiringSoonDocuments,
    final List<String> missingSkills,
    final List<String> unverifiedSkills,
    final List<String> reasons,
  }) = _$WorkerKycComplianceImpl;

  factory _WorkerKycCompliance.fromJson(Map<String, dynamic> json) =
      _$WorkerKycComplianceImpl.fromJson;

  @override
  bool get isValid;
  @override
  List<String> get missingDocuments;
  @override
  List<String> get unverifiedDocuments;
  @override
  List<String> get expiredDocuments;
  @override
  List<String> get expiringSoonDocuments;
  @override
  List<String> get missingSkills;
  @override
  List<String> get unverifiedSkills;
  @override
  List<String> get reasons;

  /// Create a copy of WorkerKycCompliance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerKycComplianceImplCopyWith<_$WorkerKycComplianceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkerProfileModel _$WorkerProfileModelFromJson(Map<String, dynamic> json) {
  return _WorkerProfileModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerProfileModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get dateOfBirth => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  String get workerType => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;
  String? get primaryCityId => throw _privateConstructorUsedError;
  String? get primaryCityName => throw _privateConstructorUsedError;
  String get submissionStatus => throw _privateConstructorUsedError;
  String get approvalStatus => throw _privateConstructorUsedError;
  bool get isSuspended => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  List<String> get roles => throw _privateConstructorUsedError;
  WorkerKycCompliance? get kycCompliance => throw _privateConstructorUsedError;

  /// Serializes this WorkerProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerProfileModelCopyWith<WorkerProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerProfileModelCopyWith<$Res> {
  factory $WorkerProfileModelCopyWith(
    WorkerProfileModel value,
    $Res Function(WorkerProfileModel) then,
  ) = _$WorkerProfileModelCopyWithImpl<$Res, WorkerProfileModel>;
  @useResult
  $Res call({
    String id,
    String userId,
    String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? bio,
    String workerType,
    int experienceYears,
    String? primaryCityId,
    String? primaryCityName,
    String submissionStatus,
    String approvalStatus,
    bool isSuspended,
    String? rejectionReason,
    String? createdAt,
    String? updatedAt,
    List<String> roles,
    WorkerKycCompliance? kycCompliance,
  });

  $WorkerKycComplianceCopyWith<$Res>? get kycCompliance;
}

/// @nodoc
class _$WorkerProfileModelCopyWithImpl<$Res, $Val extends WorkerProfileModel>
    implements $WorkerProfileModelCopyWith<$Res> {
  _$WorkerProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? firstName = null,
    Object? lastName = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? profileImageUrl = freezed,
    Object? bio = freezed,
    Object? workerType = null,
    Object? experienceYears = null,
    Object? primaryCityId = freezed,
    Object? primaryCityName = freezed,
    Object? submissionStatus = null,
    Object? approvalStatus = null,
    Object? isSuspended = null,
    Object? rejectionReason = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? roles = null,
    Object? kycCompliance = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: freezed == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String?,
            dateOfBirth: freezed == dateOfBirth
                ? _value.dateOfBirth
                : dateOfBirth // ignore: cast_nullable_to_non_nullable
                      as String?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String?,
            profileImageUrl: freezed == profileImageUrl
                ? _value.profileImageUrl
                : profileImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            bio: freezed == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerType: null == workerType
                ? _value.workerType
                : workerType // ignore: cast_nullable_to_non_nullable
                      as String,
            experienceYears: null == experienceYears
                ? _value.experienceYears
                : experienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            primaryCityId: freezed == primaryCityId
                ? _value.primaryCityId
                : primaryCityId // ignore: cast_nullable_to_non_nullable
                      as String?,
            primaryCityName: freezed == primaryCityName
                ? _value.primaryCityName
                : primaryCityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            submissionStatus: null == submissionStatus
                ? _value.submissionStatus
                : submissionStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            approvalStatus: null == approvalStatus
                ? _value.approvalStatus
                : approvalStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            isSuspended: null == isSuspended
                ? _value.isSuspended
                : isSuspended // ignore: cast_nullable_to_non_nullable
                      as bool,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            roles: null == roles
                ? _value.roles
                : roles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            kycCompliance: freezed == kycCompliance
                ? _value.kycCompliance
                : kycCompliance // ignore: cast_nullable_to_non_nullable
                      as WorkerKycCompliance?,
          )
          as $Val,
    );
  }

  /// Create a copy of WorkerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkerKycComplianceCopyWith<$Res>? get kycCompliance {
    if (_value.kycCompliance == null) {
      return null;
    }

    return $WorkerKycComplianceCopyWith<$Res>(_value.kycCompliance!, (value) {
      return _then(_value.copyWith(kycCompliance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WorkerProfileModelImplCopyWith<$Res>
    implements $WorkerProfileModelCopyWith<$Res> {
  factory _$$WorkerProfileModelImplCopyWith(
    _$WorkerProfileModelImpl value,
    $Res Function(_$WorkerProfileModelImpl) then,
  ) = __$$WorkerProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? bio,
    String workerType,
    int experienceYears,
    String? primaryCityId,
    String? primaryCityName,
    String submissionStatus,
    String approvalStatus,
    bool isSuspended,
    String? rejectionReason,
    String? createdAt,
    String? updatedAt,
    List<String> roles,
    WorkerKycCompliance? kycCompliance,
  });

  @override
  $WorkerKycComplianceCopyWith<$Res>? get kycCompliance;
}

/// @nodoc
class __$$WorkerProfileModelImplCopyWithImpl<$Res>
    extends _$WorkerProfileModelCopyWithImpl<$Res, _$WorkerProfileModelImpl>
    implements _$$WorkerProfileModelImplCopyWith<$Res> {
  __$$WorkerProfileModelImplCopyWithImpl(
    _$WorkerProfileModelImpl _value,
    $Res Function(_$WorkerProfileModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? firstName = null,
    Object? lastName = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? profileImageUrl = freezed,
    Object? bio = freezed,
    Object? workerType = null,
    Object? experienceYears = null,
    Object? primaryCityId = freezed,
    Object? primaryCityName = freezed,
    Object? submissionStatus = null,
    Object? approvalStatus = null,
    Object? isSuspended = null,
    Object? rejectionReason = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? roles = null,
    Object? kycCompliance = freezed,
  }) {
    return _then(
      _$WorkerProfileModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: freezed == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        dateOfBirth: freezed == dateOfBirth
            ? _value.dateOfBirth
            : dateOfBirth // ignore: cast_nullable_to_non_nullable
                  as String?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String?,
        profileImageUrl: freezed == profileImageUrl
            ? _value.profileImageUrl
            : profileImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        bio: freezed == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerType: null == workerType
            ? _value.workerType
            : workerType // ignore: cast_nullable_to_non_nullable
                  as String,
        experienceYears: null == experienceYears
            ? _value.experienceYears
            : experienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        primaryCityId: freezed == primaryCityId
            ? _value.primaryCityId
            : primaryCityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        primaryCityName: freezed == primaryCityName
            ? _value.primaryCityName
            : primaryCityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        submissionStatus: null == submissionStatus
            ? _value.submissionStatus
            : submissionStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        approvalStatus: null == approvalStatus
            ? _value.approvalStatus
            : approvalStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        isSuspended: null == isSuspended
            ? _value.isSuspended
            : isSuspended // ignore: cast_nullable_to_non_nullable
                  as bool,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        roles: null == roles
            ? _value._roles
            : roles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        kycCompliance: freezed == kycCompliance
            ? _value.kycCompliance
            : kycCompliance // ignore: cast_nullable_to_non_nullable
                  as WorkerKycCompliance?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerProfileModelImpl implements _WorkerProfileModel {
  const _$WorkerProfileModelImpl({
    required this.id,
    required this.userId,
    required this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.gender,
    this.profileImageUrl,
    this.bio,
    this.workerType = 'HELPER',
    this.experienceYears = 0,
    this.primaryCityId,
    this.primaryCityName,
    this.submissionStatus = 'DRAFT',
    this.approvalStatus = 'PENDING',
    this.isSuspended = false,
    this.rejectionReason,
    this.createdAt,
    this.updatedAt,
    final List<String> roles = const <String>[],
    this.kycCompliance,
  }) : _roles = roles;

  factory _$WorkerProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerProfileModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String firstName;
  @override
  final String? lastName;
  @override
  final String? dateOfBirth;
  @override
  final String? gender;
  @override
  final String? profileImageUrl;
  @override
  final String? bio;
  @override
  @JsonKey()
  final String workerType;
  @override
  @JsonKey()
  final int experienceYears;
  @override
  final String? primaryCityId;
  @override
  final String? primaryCityName;
  @override
  @JsonKey()
  final String submissionStatus;
  @override
  @JsonKey()
  final String approvalStatus;
  @override
  @JsonKey()
  final bool isSuspended;
  @override
  final String? rejectionReason;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  final List<String> _roles;
  @override
  @JsonKey()
  List<String> get roles {
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_roles);
  }

  @override
  final WorkerKycCompliance? kycCompliance;

  @override
  String toString() {
    return 'WorkerProfileModel(id: $id, userId: $userId, firstName: $firstName, lastName: $lastName, dateOfBirth: $dateOfBirth, gender: $gender, profileImageUrl: $profileImageUrl, bio: $bio, workerType: $workerType, experienceYears: $experienceYears, primaryCityId: $primaryCityId, primaryCityName: $primaryCityName, submissionStatus: $submissionStatus, approvalStatus: $approvalStatus, isSuspended: $isSuspended, rejectionReason: $rejectionReason, createdAt: $createdAt, updatedAt: $updatedAt, roles: $roles, kycCompliance: $kycCompliance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerProfileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.workerType, workerType) ||
                other.workerType == workerType) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears) &&
            (identical(other.primaryCityId, primaryCityId) ||
                other.primaryCityId == primaryCityId) &&
            (identical(other.primaryCityName, primaryCityName) ||
                other.primaryCityName == primaryCityName) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.approvalStatus, approvalStatus) ||
                other.approvalStatus == approvalStatus) &&
            (identical(other.isSuspended, isSuspended) ||
                other.isSuspended == isSuspended) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._roles, _roles) &&
            (identical(other.kycCompliance, kycCompliance) ||
                other.kycCompliance == kycCompliance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    userId,
    firstName,
    lastName,
    dateOfBirth,
    gender,
    profileImageUrl,
    bio,
    workerType,
    experienceYears,
    primaryCityId,
    primaryCityName,
    submissionStatus,
    approvalStatus,
    isSuspended,
    rejectionReason,
    createdAt,
    updatedAt,
    const DeepCollectionEquality().hash(_roles),
    kycCompliance,
  ]);

  /// Create a copy of WorkerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerProfileModelImplCopyWith<_$WorkerProfileModelImpl> get copyWith =>
      __$$WorkerProfileModelImplCopyWithImpl<_$WorkerProfileModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerProfileModelImplToJson(this);
  }
}

abstract class _WorkerProfileModel implements WorkerProfileModel {
  const factory _WorkerProfileModel({
    required final String id,
    required final String userId,
    required final String firstName,
    final String? lastName,
    final String? dateOfBirth,
    final String? gender,
    final String? profileImageUrl,
    final String? bio,
    final String workerType,
    final int experienceYears,
    final String? primaryCityId,
    final String? primaryCityName,
    final String submissionStatus,
    final String approvalStatus,
    final bool isSuspended,
    final String? rejectionReason,
    final String? createdAt,
    final String? updatedAt,
    final List<String> roles,
    final WorkerKycCompliance? kycCompliance,
  }) = _$WorkerProfileModelImpl;

  factory _WorkerProfileModel.fromJson(Map<String, dynamic> json) =
      _$WorkerProfileModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get firstName;
  @override
  String? get lastName;
  @override
  String? get dateOfBirth;
  @override
  String? get gender;
  @override
  String? get profileImageUrl;
  @override
  String? get bio;
  @override
  String get workerType;
  @override
  int get experienceYears;
  @override
  String? get primaryCityId;
  @override
  String? get primaryCityName;
  @override
  String get submissionStatus;
  @override
  String get approvalStatus;
  @override
  bool get isSuspended;
  @override
  String? get rejectionReason;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  List<String> get roles;
  @override
  WorkerKycCompliance? get kycCompliance;

  /// Create a copy of WorkerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerProfileModelImplCopyWith<_$WorkerProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkerStatusSummary _$WorkerStatusSummaryFromJson(Map<String, dynamic> json) {
  return _WorkerStatusSummary.fromJson(json);
}

/// @nodoc
mixin _$WorkerStatusSummary {
  String get workerId => throw _privateConstructorUsedError;
  String get submissionStatus => throw _privateConstructorUsedError;
  String get approvalStatus => throw _privateConstructorUsedError;
  String get workerType => throw _privateConstructorUsedError;
  bool get isSuspended => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  bool get isReadyForSubmission => throw _privateConstructorUsedError;
  WorkerKycCompliance? get kycCompliance => throw _privateConstructorUsedError;

  /// Serializes this WorkerStatusSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerStatusSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerStatusSummaryCopyWith<WorkerStatusSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerStatusSummaryCopyWith<$Res> {
  factory $WorkerStatusSummaryCopyWith(
    WorkerStatusSummary value,
    $Res Function(WorkerStatusSummary) then,
  ) = _$WorkerStatusSummaryCopyWithImpl<$Res, WorkerStatusSummary>;
  @useResult
  $Res call({
    String workerId,
    String submissionStatus,
    String approvalStatus,
    String workerType,
    bool isSuspended,
    String? rejectionReason,
    bool isReadyForSubmission,
    WorkerKycCompliance? kycCompliance,
  });

  $WorkerKycComplianceCopyWith<$Res>? get kycCompliance;
}

/// @nodoc
class _$WorkerStatusSummaryCopyWithImpl<$Res, $Val extends WorkerStatusSummary>
    implements $WorkerStatusSummaryCopyWith<$Res> {
  _$WorkerStatusSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerStatusSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? submissionStatus = null,
    Object? approvalStatus = null,
    Object? workerType = null,
    Object? isSuspended = null,
    Object? rejectionReason = freezed,
    Object? isReadyForSubmission = null,
    Object? kycCompliance = freezed,
  }) {
    return _then(
      _value.copyWith(
            workerId: null == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String,
            submissionStatus: null == submissionStatus
                ? _value.submissionStatus
                : submissionStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            approvalStatus: null == approvalStatus
                ? _value.approvalStatus
                : approvalStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            workerType: null == workerType
                ? _value.workerType
                : workerType // ignore: cast_nullable_to_non_nullable
                      as String,
            isSuspended: null == isSuspended
                ? _value.isSuspended
                : isSuspended // ignore: cast_nullable_to_non_nullable
                      as bool,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            isReadyForSubmission: null == isReadyForSubmission
                ? _value.isReadyForSubmission
                : isReadyForSubmission // ignore: cast_nullable_to_non_nullable
                      as bool,
            kycCompliance: freezed == kycCompliance
                ? _value.kycCompliance
                : kycCompliance // ignore: cast_nullable_to_non_nullable
                      as WorkerKycCompliance?,
          )
          as $Val,
    );
  }

  /// Create a copy of WorkerStatusSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkerKycComplianceCopyWith<$Res>? get kycCompliance {
    if (_value.kycCompliance == null) {
      return null;
    }

    return $WorkerKycComplianceCopyWith<$Res>(_value.kycCompliance!, (value) {
      return _then(_value.copyWith(kycCompliance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WorkerStatusSummaryImplCopyWith<$Res>
    implements $WorkerStatusSummaryCopyWith<$Res> {
  factory _$$WorkerStatusSummaryImplCopyWith(
    _$WorkerStatusSummaryImpl value,
    $Res Function(_$WorkerStatusSummaryImpl) then,
  ) = __$$WorkerStatusSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String workerId,
    String submissionStatus,
    String approvalStatus,
    String workerType,
    bool isSuspended,
    String? rejectionReason,
    bool isReadyForSubmission,
    WorkerKycCompliance? kycCompliance,
  });

  @override
  $WorkerKycComplianceCopyWith<$Res>? get kycCompliance;
}

/// @nodoc
class __$$WorkerStatusSummaryImplCopyWithImpl<$Res>
    extends _$WorkerStatusSummaryCopyWithImpl<$Res, _$WorkerStatusSummaryImpl>
    implements _$$WorkerStatusSummaryImplCopyWith<$Res> {
  __$$WorkerStatusSummaryImplCopyWithImpl(
    _$WorkerStatusSummaryImpl _value,
    $Res Function(_$WorkerStatusSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerStatusSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? submissionStatus = null,
    Object? approvalStatus = null,
    Object? workerType = null,
    Object? isSuspended = null,
    Object? rejectionReason = freezed,
    Object? isReadyForSubmission = null,
    Object? kycCompliance = freezed,
  }) {
    return _then(
      _$WorkerStatusSummaryImpl(
        workerId: null == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String,
        submissionStatus: null == submissionStatus
            ? _value.submissionStatus
            : submissionStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        approvalStatus: null == approvalStatus
            ? _value.approvalStatus
            : approvalStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        workerType: null == workerType
            ? _value.workerType
            : workerType // ignore: cast_nullable_to_non_nullable
                  as String,
        isSuspended: null == isSuspended
            ? _value.isSuspended
            : isSuspended // ignore: cast_nullable_to_non_nullable
                  as bool,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        isReadyForSubmission: null == isReadyForSubmission
            ? _value.isReadyForSubmission
            : isReadyForSubmission // ignore: cast_nullable_to_non_nullable
                  as bool,
        kycCompliance: freezed == kycCompliance
            ? _value.kycCompliance
            : kycCompliance // ignore: cast_nullable_to_non_nullable
                  as WorkerKycCompliance?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerStatusSummaryImpl implements _WorkerStatusSummary {
  const _$WorkerStatusSummaryImpl({
    required this.workerId,
    required this.submissionStatus,
    required this.approvalStatus,
    required this.workerType,
    this.isSuspended = false,
    this.rejectionReason,
    this.isReadyForSubmission = false,
    this.kycCompliance,
  });

  factory _$WorkerStatusSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerStatusSummaryImplFromJson(json);

  @override
  final String workerId;
  @override
  final String submissionStatus;
  @override
  final String approvalStatus;
  @override
  final String workerType;
  @override
  @JsonKey()
  final bool isSuspended;
  @override
  final String? rejectionReason;
  @override
  @JsonKey()
  final bool isReadyForSubmission;
  @override
  final WorkerKycCompliance? kycCompliance;

  @override
  String toString() {
    return 'WorkerStatusSummary(workerId: $workerId, submissionStatus: $submissionStatus, approvalStatus: $approvalStatus, workerType: $workerType, isSuspended: $isSuspended, rejectionReason: $rejectionReason, isReadyForSubmission: $isReadyForSubmission, kycCompliance: $kycCompliance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerStatusSummaryImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.approvalStatus, approvalStatus) ||
                other.approvalStatus == approvalStatus) &&
            (identical(other.workerType, workerType) ||
                other.workerType == workerType) &&
            (identical(other.isSuspended, isSuspended) ||
                other.isSuspended == isSuspended) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.isReadyForSubmission, isReadyForSubmission) ||
                other.isReadyForSubmission == isReadyForSubmission) &&
            (identical(other.kycCompliance, kycCompliance) ||
                other.kycCompliance == kycCompliance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    workerId,
    submissionStatus,
    approvalStatus,
    workerType,
    isSuspended,
    rejectionReason,
    isReadyForSubmission,
    kycCompliance,
  );

  /// Create a copy of WorkerStatusSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerStatusSummaryImplCopyWith<_$WorkerStatusSummaryImpl> get copyWith =>
      __$$WorkerStatusSummaryImplCopyWithImpl<_$WorkerStatusSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerStatusSummaryImplToJson(this);
  }
}

abstract class _WorkerStatusSummary implements WorkerStatusSummary {
  const factory _WorkerStatusSummary({
    required final String workerId,
    required final String submissionStatus,
    required final String approvalStatus,
    required final String workerType,
    final bool isSuspended,
    final String? rejectionReason,
    final bool isReadyForSubmission,
    final WorkerKycCompliance? kycCompliance,
  }) = _$WorkerStatusSummaryImpl;

  factory _WorkerStatusSummary.fromJson(Map<String, dynamic> json) =
      _$WorkerStatusSummaryImpl.fromJson;

  @override
  String get workerId;
  @override
  String get submissionStatus;
  @override
  String get approvalStatus;
  @override
  String get workerType;
  @override
  bool get isSuspended;
  @override
  String? get rejectionReason;
  @override
  bool get isReadyForSubmission;
  @override
  WorkerKycCompliance? get kycCompliance;

  /// Create a copy of WorkerStatusSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerStatusSummaryImplCopyWith<_$WorkerStatusSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkerDocumentModel _$WorkerDocumentModelFromJson(Map<String, dynamic> json) {
  return _WorkerDocumentModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerDocumentModel {
  String get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String get documentType => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get expiryDate => throw _privateConstructorUsedError;
  String get uploadedAt => throw _privateConstructorUsedError;
  bool get isLatest => throw _privateConstructorUsedError;
  bool get isExpired => throw _privateConstructorUsedError;
  bool get isExpiringSoon => throw _privateConstructorUsedError;
  int get daysRemaining => throw _privateConstructorUsedError;
  bool get hasFile => throw _privateConstructorUsedError;

  /// Serializes this WorkerDocumentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerDocumentModelCopyWith<WorkerDocumentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerDocumentModelCopyWith<$Res> {
  factory $WorkerDocumentModelCopyWith(
    WorkerDocumentModel value,
    $Res Function(WorkerDocumentModel) then,
  ) = _$WorkerDocumentModelCopyWithImpl<$Res, WorkerDocumentModel>;
  @useResult
  $Res call({
    String id,
    String? workerId,
    String documentType,
    String verificationStatus,
    String? rejectionReason,
    String? expiryDate,
    String uploadedAt,
    bool isLatest,
    bool isExpired,
    bool isExpiringSoon,
    int daysRemaining,
    bool hasFile,
  });
}

/// @nodoc
class _$WorkerDocumentModelCopyWithImpl<$Res, $Val extends WorkerDocumentModel>
    implements $WorkerDocumentModelCopyWith<$Res> {
  _$WorkerDocumentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = freezed,
    Object? documentType = null,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? expiryDate = freezed,
    Object? uploadedAt = null,
    Object? isLatest = null,
    Object? isExpired = null,
    Object? isExpiringSoon = null,
    Object? daysRemaining = null,
    Object? hasFile = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            workerId: freezed == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            documentType: null == documentType
                ? _value.documentType
                : documentType // ignore: cast_nullable_to_non_nullable
                      as String,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            uploadedAt: null == uploadedAt
                ? _value.uploadedAt
                : uploadedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            isLatest: null == isLatest
                ? _value.isLatest
                : isLatest // ignore: cast_nullable_to_non_nullable
                      as bool,
            isExpired: null == isExpired
                ? _value.isExpired
                : isExpired // ignore: cast_nullable_to_non_nullable
                      as bool,
            isExpiringSoon: null == isExpiringSoon
                ? _value.isExpiringSoon
                : isExpiringSoon // ignore: cast_nullable_to_non_nullable
                      as bool,
            daysRemaining: null == daysRemaining
                ? _value.daysRemaining
                : daysRemaining // ignore: cast_nullable_to_non_nullable
                      as int,
            hasFile: null == hasFile
                ? _value.hasFile
                : hasFile // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkerDocumentModelImplCopyWith<$Res>
    implements $WorkerDocumentModelCopyWith<$Res> {
  factory _$$WorkerDocumentModelImplCopyWith(
    _$WorkerDocumentModelImpl value,
    $Res Function(_$WorkerDocumentModelImpl) then,
  ) = __$$WorkerDocumentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? workerId,
    String documentType,
    String verificationStatus,
    String? rejectionReason,
    String? expiryDate,
    String uploadedAt,
    bool isLatest,
    bool isExpired,
    bool isExpiringSoon,
    int daysRemaining,
    bool hasFile,
  });
}

/// @nodoc
class __$$WorkerDocumentModelImplCopyWithImpl<$Res>
    extends _$WorkerDocumentModelCopyWithImpl<$Res, _$WorkerDocumentModelImpl>
    implements _$$WorkerDocumentModelImplCopyWith<$Res> {
  __$$WorkerDocumentModelImplCopyWithImpl(
    _$WorkerDocumentModelImpl _value,
    $Res Function(_$WorkerDocumentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = freezed,
    Object? documentType = null,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? expiryDate = freezed,
    Object? uploadedAt = null,
    Object? isLatest = null,
    Object? isExpired = null,
    Object? isExpiringSoon = null,
    Object? daysRemaining = null,
    Object? hasFile = null,
  }) {
    return _then(
      _$WorkerDocumentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        workerId: freezed == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        documentType: null == documentType
            ? _value.documentType
            : documentType // ignore: cast_nullable_to_non_nullable
                  as String,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        uploadedAt: null == uploadedAt
            ? _value.uploadedAt
            : uploadedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        isLatest: null == isLatest
            ? _value.isLatest
            : isLatest // ignore: cast_nullable_to_non_nullable
                  as bool,
        isExpired: null == isExpired
            ? _value.isExpired
            : isExpired // ignore: cast_nullable_to_non_nullable
                  as bool,
        isExpiringSoon: null == isExpiringSoon
            ? _value.isExpiringSoon
            : isExpiringSoon // ignore: cast_nullable_to_non_nullable
                  as bool,
        daysRemaining: null == daysRemaining
            ? _value.daysRemaining
            : daysRemaining // ignore: cast_nullable_to_non_nullable
                  as int,
        hasFile: null == hasFile
            ? _value.hasFile
            : hasFile // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerDocumentModelImpl implements _WorkerDocumentModel {
  const _$WorkerDocumentModelImpl({
    required this.id,
    this.workerId,
    required this.documentType,
    this.verificationStatus = 'PENDING',
    this.rejectionReason,
    this.expiryDate,
    required this.uploadedAt,
    this.isLatest = true,
    this.isExpired = false,
    this.isExpiringSoon = false,
    this.daysRemaining = -1,
    this.hasFile = true,
  });

  factory _$WorkerDocumentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerDocumentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? workerId;
  @override
  final String documentType;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  final String? rejectionReason;
  @override
  final String? expiryDate;
  @override
  final String uploadedAt;
  @override
  @JsonKey()
  final bool isLatest;
  @override
  @JsonKey()
  final bool isExpired;
  @override
  @JsonKey()
  final bool isExpiringSoon;
  @override
  @JsonKey()
  final int daysRemaining;
  @override
  @JsonKey()
  final bool hasFile;

  @override
  String toString() {
    return 'WorkerDocumentModel(id: $id, workerId: $workerId, documentType: $documentType, verificationStatus: $verificationStatus, rejectionReason: $rejectionReason, expiryDate: $expiryDate, uploadedAt: $uploadedAt, isLatest: $isLatest, isExpired: $isExpired, isExpiringSoon: $isExpiringSoon, daysRemaining: $daysRemaining, hasFile: $hasFile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerDocumentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.documentType, documentType) ||
                other.documentType == documentType) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt) &&
            (identical(other.isLatest, isLatest) ||
                other.isLatest == isLatest) &&
            (identical(other.isExpired, isExpired) ||
                other.isExpired == isExpired) &&
            (identical(other.isExpiringSoon, isExpiringSoon) ||
                other.isExpiringSoon == isExpiringSoon) &&
            (identical(other.daysRemaining, daysRemaining) ||
                other.daysRemaining == daysRemaining) &&
            (identical(other.hasFile, hasFile) || other.hasFile == hasFile));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    workerId,
    documentType,
    verificationStatus,
    rejectionReason,
    expiryDate,
    uploadedAt,
    isLatest,
    isExpired,
    isExpiringSoon,
    daysRemaining,
    hasFile,
  );

  /// Create a copy of WorkerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerDocumentModelImplCopyWith<_$WorkerDocumentModelImpl> get copyWith =>
      __$$WorkerDocumentModelImplCopyWithImpl<_$WorkerDocumentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerDocumentModelImplToJson(this);
  }
}

abstract class _WorkerDocumentModel implements WorkerDocumentModel {
  const factory _WorkerDocumentModel({
    required final String id,
    final String? workerId,
    required final String documentType,
    final String verificationStatus,
    final String? rejectionReason,
    final String? expiryDate,
    required final String uploadedAt,
    final bool isLatest,
    final bool isExpired,
    final bool isExpiringSoon,
    final int daysRemaining,
    final bool hasFile,
  }) = _$WorkerDocumentModelImpl;

  factory _WorkerDocumentModel.fromJson(Map<String, dynamic> json) =
      _$WorkerDocumentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get workerId;
  @override
  String get documentType;
  @override
  String get verificationStatus;
  @override
  String? get rejectionReason;
  @override
  String? get expiryDate;
  @override
  String get uploadedAt;
  @override
  bool get isLatest;
  @override
  bool get isExpired;
  @override
  bool get isExpiringSoon;
  @override
  int get daysRemaining;
  @override
  bool get hasFile;

  /// Create a copy of WorkerDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerDocumentModelImplCopyWith<_$WorkerDocumentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkerSkillModel _$WorkerSkillModelFromJson(Map<String, dynamic> json) {
  return _WorkerSkillModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerSkillModel {
  String get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String get serviceCategoryId => throw _privateConstructorUsedError;
  String? get serviceCategoryName => throw _privateConstructorUsedError;
  String? get serviceCategoryCode => throw _privateConstructorUsedError;
  String? get categoryName => throw _privateConstructorUsedError;
  String? get categoryCode => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;
  String get verificationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this WorkerSkillModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerSkillModelCopyWith<WorkerSkillModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerSkillModelCopyWith<$Res> {
  factory $WorkerSkillModelCopyWith(
    WorkerSkillModel value,
    $Res Function(WorkerSkillModel) then,
  ) = _$WorkerSkillModelCopyWithImpl<$Res, WorkerSkillModel>;
  @useResult
  $Res call({
    String id,
    String? workerId,
    String serviceCategoryId,
    String? serviceCategoryName,
    String? serviceCategoryCode,
    String? categoryName,
    String? categoryCode,
    int experienceYears,
    String verificationStatus,
    String? rejectionReason,
    bool isActive,
  });
}

/// @nodoc
class _$WorkerSkillModelCopyWithImpl<$Res, $Val extends WorkerSkillModel>
    implements $WorkerSkillModelCopyWith<$Res> {
  _$WorkerSkillModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = freezed,
    Object? serviceCategoryId = null,
    Object? serviceCategoryName = freezed,
    Object? serviceCategoryCode = freezed,
    Object? categoryName = freezed,
    Object? categoryCode = freezed,
    Object? experienceYears = null,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            workerId: freezed == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            serviceCategoryId: null == serviceCategoryId
                ? _value.serviceCategoryId
                : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceCategoryName: freezed == serviceCategoryName
                ? _value.serviceCategoryName
                : serviceCategoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            serviceCategoryCode: freezed == serviceCategoryCode
                ? _value.serviceCategoryCode
                : serviceCategoryCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryName: freezed == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryCode: freezed == categoryCode
                ? _value.categoryCode
                : categoryCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            experienceYears: null == experienceYears
                ? _value.experienceYears
                : experienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            verificationStatus: null == verificationStatus
                ? _value.verificationStatus
                : verificationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkerSkillModelImplCopyWith<$Res>
    implements $WorkerSkillModelCopyWith<$Res> {
  factory _$$WorkerSkillModelImplCopyWith(
    _$WorkerSkillModelImpl value,
    $Res Function(_$WorkerSkillModelImpl) then,
  ) = __$$WorkerSkillModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? workerId,
    String serviceCategoryId,
    String? serviceCategoryName,
    String? serviceCategoryCode,
    String? categoryName,
    String? categoryCode,
    int experienceYears,
    String verificationStatus,
    String? rejectionReason,
    bool isActive,
  });
}

/// @nodoc
class __$$WorkerSkillModelImplCopyWithImpl<$Res>
    extends _$WorkerSkillModelCopyWithImpl<$Res, _$WorkerSkillModelImpl>
    implements _$$WorkerSkillModelImplCopyWith<$Res> {
  __$$WorkerSkillModelImplCopyWithImpl(
    _$WorkerSkillModelImpl _value,
    $Res Function(_$WorkerSkillModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = freezed,
    Object? serviceCategoryId = null,
    Object? serviceCategoryName = freezed,
    Object? serviceCategoryCode = freezed,
    Object? categoryName = freezed,
    Object? categoryCode = freezed,
    Object? experienceYears = null,
    Object? verificationStatus = null,
    Object? rejectionReason = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$WorkerSkillModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        workerId: freezed == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        serviceCategoryId: null == serviceCategoryId
            ? _value.serviceCategoryId
            : serviceCategoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceCategoryName: freezed == serviceCategoryName
            ? _value.serviceCategoryName
            : serviceCategoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        serviceCategoryCode: freezed == serviceCategoryCode
            ? _value.serviceCategoryCode
            : serviceCategoryCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryName: freezed == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryCode: freezed == categoryCode
            ? _value.categoryCode
            : categoryCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        experienceYears: null == experienceYears
            ? _value.experienceYears
            : experienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        verificationStatus: null == verificationStatus
            ? _value.verificationStatus
            : verificationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerSkillModelImpl implements _WorkerSkillModel {
  const _$WorkerSkillModelImpl({
    required this.id,
    this.workerId,
    required this.serviceCategoryId,
    this.serviceCategoryName,
    this.serviceCategoryCode,
    this.categoryName,
    this.categoryCode,
    this.experienceYears = 0,
    this.verificationStatus = 'PENDING',
    this.rejectionReason,
    this.isActive = true,
  });

  factory _$WorkerSkillModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerSkillModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? workerId;
  @override
  final String serviceCategoryId;
  @override
  final String? serviceCategoryName;
  @override
  final String? serviceCategoryCode;
  @override
  final String? categoryName;
  @override
  final String? categoryCode;
  @override
  @JsonKey()
  final int experienceYears;
  @override
  @JsonKey()
  final String verificationStatus;
  @override
  final String? rejectionReason;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'WorkerSkillModel(id: $id, workerId: $workerId, serviceCategoryId: $serviceCategoryId, serviceCategoryName: $serviceCategoryName, serviceCategoryCode: $serviceCategoryCode, categoryName: $categoryName, categoryCode: $categoryCode, experienceYears: $experienceYears, verificationStatus: $verificationStatus, rejectionReason: $rejectionReason, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerSkillModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.serviceCategoryId, serviceCategoryId) ||
                other.serviceCategoryId == serviceCategoryId) &&
            (identical(other.serviceCategoryName, serviceCategoryName) ||
                other.serviceCategoryName == serviceCategoryName) &&
            (identical(other.serviceCategoryCode, serviceCategoryCode) ||
                other.serviceCategoryCode == serviceCategoryCode) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.categoryCode, categoryCode) ||
                other.categoryCode == categoryCode) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    workerId,
    serviceCategoryId,
    serviceCategoryName,
    serviceCategoryCode,
    categoryName,
    categoryCode,
    experienceYears,
    verificationStatus,
    rejectionReason,
    isActive,
  );

  /// Create a copy of WorkerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerSkillModelImplCopyWith<_$WorkerSkillModelImpl> get copyWith =>
      __$$WorkerSkillModelImplCopyWithImpl<_$WorkerSkillModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerSkillModelImplToJson(this);
  }
}

abstract class _WorkerSkillModel implements WorkerSkillModel {
  const factory _WorkerSkillModel({
    required final String id,
    final String? workerId,
    required final String serviceCategoryId,
    final String? serviceCategoryName,
    final String? serviceCategoryCode,
    final String? categoryName,
    final String? categoryCode,
    final int experienceYears,
    final String verificationStatus,
    final String? rejectionReason,
    final bool isActive,
  }) = _$WorkerSkillModelImpl;

  factory _WorkerSkillModel.fromJson(Map<String, dynamic> json) =
      _$WorkerSkillModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get workerId;
  @override
  String get serviceCategoryId;
  @override
  String? get serviceCategoryName;
  @override
  String? get serviceCategoryCode;
  @override
  String? get categoryName;
  @override
  String? get categoryCode;
  @override
  int get experienceYears;
  @override
  String get verificationStatus;
  @override
  String? get rejectionReason;
  @override
  bool get isActive;

  /// Create a copy of WorkerSkillModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerSkillModelImplCopyWith<_$WorkerSkillModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkerInvitationModel _$WorkerInvitationModelFromJson(
  Map<String, dynamic> json,
) {
  return _WorkerInvitationModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerInvitationModel {
  String get id => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  String? get partnerBusinessName => throw _privateConstructorUsedError;
  String get invitedMobile => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get workerUserId => throw _privateConstructorUsedError;
  String get invitationStatus => throw _privateConstructorUsedError;
  String? get proposedRole => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String get expiresAt => throw _privateConstructorUsedError;
  String? get respondedAt => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  String? get revokedAt => throw _privateConstructorUsedError;
  int get resendCount => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  bool get isExpired => throw _privateConstructorUsedError;
  String? get invitationToken => throw _privateConstructorUsedError;

  /// Serializes this WorkerInvitationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerInvitationModelCopyWith<WorkerInvitationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerInvitationModelCopyWith<$Res> {
  factory $WorkerInvitationModelCopyWith(
    WorkerInvitationModel value,
    $Res Function(WorkerInvitationModel) then,
  ) = _$WorkerInvitationModelCopyWithImpl<$Res, WorkerInvitationModel>;
  @useResult
  $Res call({
    String id,
    String partnerId,
    String? partnerBusinessName,
    String invitedMobile,
    String? workerName,
    String? workerUserId,
    String invitationStatus,
    String? proposedRole,
    String? notes,
    String expiresAt,
    String? respondedAt,
    String? rejectionReason,
    String? revokedAt,
    int resendCount,
    String? createdAt,
    bool isExpired,
    String? invitationToken,
  });
}

/// @nodoc
class _$WorkerInvitationModelCopyWithImpl<
  $Res,
  $Val extends WorkerInvitationModel
>
    implements $WorkerInvitationModelCopyWith<$Res> {
  _$WorkerInvitationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? invitedMobile = null,
    Object? workerName = freezed,
    Object? workerUserId = freezed,
    Object? invitationStatus = null,
    Object? proposedRole = freezed,
    Object? notes = freezed,
    Object? expiresAt = null,
    Object? respondedAt = freezed,
    Object? rejectionReason = freezed,
    Object? revokedAt = freezed,
    Object? resendCount = null,
    Object? createdAt = freezed,
    Object? isExpired = null,
    Object? invitationToken = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerBusinessName: freezed == partnerBusinessName
                ? _value.partnerBusinessName
                : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            invitedMobile: null == invitedMobile
                ? _value.invitedMobile
                : invitedMobile // ignore: cast_nullable_to_non_nullable
                      as String,
            workerName: freezed == workerName
                ? _value.workerName
                : workerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerUserId: freezed == workerUserId
                ? _value.workerUserId
                : workerUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            invitationStatus: null == invitationStatus
                ? _value.invitationStatus
                : invitationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            proposedRole: freezed == proposedRole
                ? _value.proposedRole
                : proposedRole // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiresAt: null == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as String,
            respondedAt: freezed == respondedAt
                ? _value.respondedAt
                : respondedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            revokedAt: freezed == revokedAt
                ? _value.revokedAt
                : revokedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            resendCount: null == resendCount
                ? _value.resendCount
                : resendCount // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            isExpired: null == isExpired
                ? _value.isExpired
                : isExpired // ignore: cast_nullable_to_non_nullable
                      as bool,
            invitationToken: freezed == invitationToken
                ? _value.invitationToken
                : invitationToken // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkerInvitationModelImplCopyWith<$Res>
    implements $WorkerInvitationModelCopyWith<$Res> {
  factory _$$WorkerInvitationModelImplCopyWith(
    _$WorkerInvitationModelImpl value,
    $Res Function(_$WorkerInvitationModelImpl) then,
  ) = __$$WorkerInvitationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String partnerId,
    String? partnerBusinessName,
    String invitedMobile,
    String? workerName,
    String? workerUserId,
    String invitationStatus,
    String? proposedRole,
    String? notes,
    String expiresAt,
    String? respondedAt,
    String? rejectionReason,
    String? revokedAt,
    int resendCount,
    String? createdAt,
    bool isExpired,
    String? invitationToken,
  });
}

/// @nodoc
class __$$WorkerInvitationModelImplCopyWithImpl<$Res>
    extends
        _$WorkerInvitationModelCopyWithImpl<$Res, _$WorkerInvitationModelImpl>
    implements _$$WorkerInvitationModelImplCopyWith<$Res> {
  __$$WorkerInvitationModelImplCopyWithImpl(
    _$WorkerInvitationModelImpl _value,
    $Res Function(_$WorkerInvitationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? invitedMobile = null,
    Object? workerName = freezed,
    Object? workerUserId = freezed,
    Object? invitationStatus = null,
    Object? proposedRole = freezed,
    Object? notes = freezed,
    Object? expiresAt = null,
    Object? respondedAt = freezed,
    Object? rejectionReason = freezed,
    Object? revokedAt = freezed,
    Object? resendCount = null,
    Object? createdAt = freezed,
    Object? isExpired = null,
    Object? invitationToken = freezed,
  }) {
    return _then(
      _$WorkerInvitationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerBusinessName: freezed == partnerBusinessName
            ? _value.partnerBusinessName
            : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        invitedMobile: null == invitedMobile
            ? _value.invitedMobile
            : invitedMobile // ignore: cast_nullable_to_non_nullable
                  as String,
        workerName: freezed == workerName
            ? _value.workerName
            : workerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerUserId: freezed == workerUserId
            ? _value.workerUserId
            : workerUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        invitationStatus: null == invitationStatus
            ? _value.invitationStatus
            : invitationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        proposedRole: freezed == proposedRole
            ? _value.proposedRole
            : proposedRole // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresAt: null == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as String,
        respondedAt: freezed == respondedAt
            ? _value.respondedAt
            : respondedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        revokedAt: freezed == revokedAt
            ? _value.revokedAt
            : revokedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        resendCount: null == resendCount
            ? _value.resendCount
            : resendCount // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        isExpired: null == isExpired
            ? _value.isExpired
            : isExpired // ignore: cast_nullable_to_non_nullable
                  as bool,
        invitationToken: freezed == invitationToken
            ? _value.invitationToken
            : invitationToken // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerInvitationModelImpl implements _WorkerInvitationModel {
  const _$WorkerInvitationModelImpl({
    required this.id,
    required this.partnerId,
    this.partnerBusinessName,
    required this.invitedMobile,
    this.workerName,
    this.workerUserId,
    this.invitationStatus = 'PENDING',
    this.proposedRole,
    this.notes,
    required this.expiresAt,
    this.respondedAt,
    this.rejectionReason,
    this.revokedAt,
    this.resendCount = 0,
    this.createdAt,
    this.isExpired = false,
    this.invitationToken,
  });

  factory _$WorkerInvitationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerInvitationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String partnerId;
  @override
  final String? partnerBusinessName;
  @override
  final String invitedMobile;
  @override
  final String? workerName;
  @override
  final String? workerUserId;
  @override
  @JsonKey()
  final String invitationStatus;
  @override
  final String? proposedRole;
  @override
  final String? notes;
  @override
  final String expiresAt;
  @override
  final String? respondedAt;
  @override
  final String? rejectionReason;
  @override
  final String? revokedAt;
  @override
  @JsonKey()
  final int resendCount;
  @override
  final String? createdAt;
  @override
  @JsonKey()
  final bool isExpired;
  @override
  final String? invitationToken;

  @override
  String toString() {
    return 'WorkerInvitationModel(id: $id, partnerId: $partnerId, partnerBusinessName: $partnerBusinessName, invitedMobile: $invitedMobile, workerName: $workerName, workerUserId: $workerUserId, invitationStatus: $invitationStatus, proposedRole: $proposedRole, notes: $notes, expiresAt: $expiresAt, respondedAt: $respondedAt, rejectionReason: $rejectionReason, revokedAt: $revokedAt, resendCount: $resendCount, createdAt: $createdAt, isExpired: $isExpired, invitationToken: $invitationToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerInvitationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.partnerBusinessName, partnerBusinessName) ||
                other.partnerBusinessName == partnerBusinessName) &&
            (identical(other.invitedMobile, invitedMobile) ||
                other.invitedMobile == invitedMobile) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.workerUserId, workerUserId) ||
                other.workerUserId == workerUserId) &&
            (identical(other.invitationStatus, invitationStatus) ||
                other.invitationStatus == invitationStatus) &&
            (identical(other.proposedRole, proposedRole) ||
                other.proposedRole == proposedRole) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.respondedAt, respondedAt) ||
                other.respondedAt == respondedAt) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.revokedAt, revokedAt) ||
                other.revokedAt == revokedAt) &&
            (identical(other.resendCount, resendCount) ||
                other.resendCount == resendCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isExpired, isExpired) ||
                other.isExpired == isExpired) &&
            (identical(other.invitationToken, invitationToken) ||
                other.invitationToken == invitationToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    partnerId,
    partnerBusinessName,
    invitedMobile,
    workerName,
    workerUserId,
    invitationStatus,
    proposedRole,
    notes,
    expiresAt,
    respondedAt,
    rejectionReason,
    revokedAt,
    resendCount,
    createdAt,
    isExpired,
    invitationToken,
  );

  /// Create a copy of WorkerInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerInvitationModelImplCopyWith<_$WorkerInvitationModelImpl>
  get copyWith =>
      __$$WorkerInvitationModelImplCopyWithImpl<_$WorkerInvitationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerInvitationModelImplToJson(this);
  }
}

abstract class _WorkerInvitationModel implements WorkerInvitationModel {
  const factory _WorkerInvitationModel({
    required final String id,
    required final String partnerId,
    final String? partnerBusinessName,
    required final String invitedMobile,
    final String? workerName,
    final String? workerUserId,
    final String invitationStatus,
    final String? proposedRole,
    final String? notes,
    required final String expiresAt,
    final String? respondedAt,
    final String? rejectionReason,
    final String? revokedAt,
    final int resendCount,
    final String? createdAt,
    final bool isExpired,
    final String? invitationToken,
  }) = _$WorkerInvitationModelImpl;

  factory _WorkerInvitationModel.fromJson(Map<String, dynamic> json) =
      _$WorkerInvitationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get partnerId;
  @override
  String? get partnerBusinessName;
  @override
  String get invitedMobile;
  @override
  String? get workerName;
  @override
  String? get workerUserId;
  @override
  String get invitationStatus;
  @override
  String? get proposedRole;
  @override
  String? get notes;
  @override
  String get expiresAt;
  @override
  String? get respondedAt;
  @override
  String? get rejectionReason;
  @override
  String? get revokedAt;
  @override
  int get resendCount;
  @override
  String? get createdAt;
  @override
  bool get isExpired;
  @override
  String? get invitationToken;

  /// Create a copy of WorkerInvitationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerInvitationModelImplCopyWith<_$WorkerInvitationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WorkerAffiliationModel _$WorkerAffiliationModelFromJson(
  Map<String, dynamic> json,
) {
  return _WorkerAffiliationModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerAffiliationModel {
  String get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerFirstName => throw _privateConstructorUsedError;
  String? get workerLastName => throw _privateConstructorUsedError;
  String? get workerMobile => throw _privateConstructorUsedError;
  String? get workerType => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  String? get partnerBusinessName => throw _privateConstructorUsedError;
  String? get partnerMobile => throw _privateConstructorUsedError;
  String? get invitationId => throw _privateConstructorUsedError;
  String get affiliationStatus => throw _privateConstructorUsedError;
  String? get consentGivenAt => throw _privateConstructorUsedError;
  String get affiliatedAt => throw _privateConstructorUsedError;
  String? get terminatedAt => throw _privateConstructorUsedError;
  String? get terminationReason => throw _privateConstructorUsedError;

  /// Serializes this WorkerAffiliationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerAffiliationModelCopyWith<WorkerAffiliationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerAffiliationModelCopyWith<$Res> {
  factory $WorkerAffiliationModelCopyWith(
    WorkerAffiliationModel value,
    $Res Function(WorkerAffiliationModel) then,
  ) = _$WorkerAffiliationModelCopyWithImpl<$Res, WorkerAffiliationModel>;
  @useResult
  $Res call({
    String id,
    String? workerId,
    String? workerFirstName,
    String? workerLastName,
    String? workerMobile,
    String? workerType,
    String partnerId,
    String? partnerBusinessName,
    String? partnerMobile,
    String? invitationId,
    String affiliationStatus,
    String? consentGivenAt,
    String affiliatedAt,
    String? terminatedAt,
    String? terminationReason,
  });
}

/// @nodoc
class _$WorkerAffiliationModelCopyWithImpl<
  $Res,
  $Val extends WorkerAffiliationModel
>
    implements $WorkerAffiliationModelCopyWith<$Res> {
  _$WorkerAffiliationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = freezed,
    Object? workerFirstName = freezed,
    Object? workerLastName = freezed,
    Object? workerMobile = freezed,
    Object? workerType = freezed,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? partnerMobile = freezed,
    Object? invitationId = freezed,
    Object? affiliationStatus = null,
    Object? consentGivenAt = freezed,
    Object? affiliatedAt = null,
    Object? terminatedAt = freezed,
    Object? terminationReason = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            workerId: freezed == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerFirstName: freezed == workerFirstName
                ? _value.workerFirstName
                : workerFirstName // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerLastName: freezed == workerLastName
                ? _value.workerLastName
                : workerLastName // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerMobile: freezed == workerMobile
                ? _value.workerMobile
                : workerMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            workerType: freezed == workerType
                ? _value.workerType
                : workerType // ignore: cast_nullable_to_non_nullable
                      as String?,
            partnerId: null == partnerId
                ? _value.partnerId
                : partnerId // ignore: cast_nullable_to_non_nullable
                      as String,
            partnerBusinessName: freezed == partnerBusinessName
                ? _value.partnerBusinessName
                : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            partnerMobile: freezed == partnerMobile
                ? _value.partnerMobile
                : partnerMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            invitationId: freezed == invitationId
                ? _value.invitationId
                : invitationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            affiliationStatus: null == affiliationStatus
                ? _value.affiliationStatus
                : affiliationStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            consentGivenAt: freezed == consentGivenAt
                ? _value.consentGivenAt
                : consentGivenAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            affiliatedAt: null == affiliatedAt
                ? _value.affiliatedAt
                : affiliatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            terminatedAt: freezed == terminatedAt
                ? _value.terminatedAt
                : terminatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            terminationReason: freezed == terminationReason
                ? _value.terminationReason
                : terminationReason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkerAffiliationModelImplCopyWith<$Res>
    implements $WorkerAffiliationModelCopyWith<$Res> {
  factory _$$WorkerAffiliationModelImplCopyWith(
    _$WorkerAffiliationModelImpl value,
    $Res Function(_$WorkerAffiliationModelImpl) then,
  ) = __$$WorkerAffiliationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? workerId,
    String? workerFirstName,
    String? workerLastName,
    String? workerMobile,
    String? workerType,
    String partnerId,
    String? partnerBusinessName,
    String? partnerMobile,
    String? invitationId,
    String affiliationStatus,
    String? consentGivenAt,
    String affiliatedAt,
    String? terminatedAt,
    String? terminationReason,
  });
}

/// @nodoc
class __$$WorkerAffiliationModelImplCopyWithImpl<$Res>
    extends
        _$WorkerAffiliationModelCopyWithImpl<$Res, _$WorkerAffiliationModelImpl>
    implements _$$WorkerAffiliationModelImplCopyWith<$Res> {
  __$$WorkerAffiliationModelImplCopyWithImpl(
    _$WorkerAffiliationModelImpl _value,
    $Res Function(_$WorkerAffiliationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = freezed,
    Object? workerFirstName = freezed,
    Object? workerLastName = freezed,
    Object? workerMobile = freezed,
    Object? workerType = freezed,
    Object? partnerId = null,
    Object? partnerBusinessName = freezed,
    Object? partnerMobile = freezed,
    Object? invitationId = freezed,
    Object? affiliationStatus = null,
    Object? consentGivenAt = freezed,
    Object? affiliatedAt = null,
    Object? terminatedAt = freezed,
    Object? terminationReason = freezed,
  }) {
    return _then(
      _$WorkerAffiliationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        workerId: freezed == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerFirstName: freezed == workerFirstName
            ? _value.workerFirstName
            : workerFirstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerLastName: freezed == workerLastName
            ? _value.workerLastName
            : workerLastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerMobile: freezed == workerMobile
            ? _value.workerMobile
            : workerMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        workerType: freezed == workerType
            ? _value.workerType
            : workerType // ignore: cast_nullable_to_non_nullable
                  as String?,
        partnerId: null == partnerId
            ? _value.partnerId
            : partnerId // ignore: cast_nullable_to_non_nullable
                  as String,
        partnerBusinessName: freezed == partnerBusinessName
            ? _value.partnerBusinessName
            : partnerBusinessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        partnerMobile: freezed == partnerMobile
            ? _value.partnerMobile
            : partnerMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        invitationId: freezed == invitationId
            ? _value.invitationId
            : invitationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        affiliationStatus: null == affiliationStatus
            ? _value.affiliationStatus
            : affiliationStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        consentGivenAt: freezed == consentGivenAt
            ? _value.consentGivenAt
            : consentGivenAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        affiliatedAt: null == affiliatedAt
            ? _value.affiliatedAt
            : affiliatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        terminatedAt: freezed == terminatedAt
            ? _value.terminatedAt
            : terminatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        terminationReason: freezed == terminationReason
            ? _value.terminationReason
            : terminationReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerAffiliationModelImpl implements _WorkerAffiliationModel {
  const _$WorkerAffiliationModelImpl({
    required this.id,
    this.workerId,
    this.workerFirstName,
    this.workerLastName,
    this.workerMobile,
    this.workerType,
    required this.partnerId,
    this.partnerBusinessName,
    this.partnerMobile,
    this.invitationId,
    this.affiliationStatus = 'ACTIVE',
    this.consentGivenAt,
    required this.affiliatedAt,
    this.terminatedAt,
    this.terminationReason,
  });

  factory _$WorkerAffiliationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerAffiliationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? workerId;
  @override
  final String? workerFirstName;
  @override
  final String? workerLastName;
  @override
  final String? workerMobile;
  @override
  final String? workerType;
  @override
  final String partnerId;
  @override
  final String? partnerBusinessName;
  @override
  final String? partnerMobile;
  @override
  final String? invitationId;
  @override
  @JsonKey()
  final String affiliationStatus;
  @override
  final String? consentGivenAt;
  @override
  final String affiliatedAt;
  @override
  final String? terminatedAt;
  @override
  final String? terminationReason;

  @override
  String toString() {
    return 'WorkerAffiliationModel(id: $id, workerId: $workerId, workerFirstName: $workerFirstName, workerLastName: $workerLastName, workerMobile: $workerMobile, workerType: $workerType, partnerId: $partnerId, partnerBusinessName: $partnerBusinessName, partnerMobile: $partnerMobile, invitationId: $invitationId, affiliationStatus: $affiliationStatus, consentGivenAt: $consentGivenAt, affiliatedAt: $affiliatedAt, terminatedAt: $terminatedAt, terminationReason: $terminationReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerAffiliationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerFirstName, workerFirstName) ||
                other.workerFirstName == workerFirstName) &&
            (identical(other.workerLastName, workerLastName) ||
                other.workerLastName == workerLastName) &&
            (identical(other.workerMobile, workerMobile) ||
                other.workerMobile == workerMobile) &&
            (identical(other.workerType, workerType) ||
                other.workerType == workerType) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.partnerBusinessName, partnerBusinessName) ||
                other.partnerBusinessName == partnerBusinessName) &&
            (identical(other.partnerMobile, partnerMobile) ||
                other.partnerMobile == partnerMobile) &&
            (identical(other.invitationId, invitationId) ||
                other.invitationId == invitationId) &&
            (identical(other.affiliationStatus, affiliationStatus) ||
                other.affiliationStatus == affiliationStatus) &&
            (identical(other.consentGivenAt, consentGivenAt) ||
                other.consentGivenAt == consentGivenAt) &&
            (identical(other.affiliatedAt, affiliatedAt) ||
                other.affiliatedAt == affiliatedAt) &&
            (identical(other.terminatedAt, terminatedAt) ||
                other.terminatedAt == terminatedAt) &&
            (identical(other.terminationReason, terminationReason) ||
                other.terminationReason == terminationReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    workerId,
    workerFirstName,
    workerLastName,
    workerMobile,
    workerType,
    partnerId,
    partnerBusinessName,
    partnerMobile,
    invitationId,
    affiliationStatus,
    consentGivenAt,
    affiliatedAt,
    terminatedAt,
    terminationReason,
  );

  /// Create a copy of WorkerAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerAffiliationModelImplCopyWith<_$WorkerAffiliationModelImpl>
  get copyWith =>
      __$$WorkerAffiliationModelImplCopyWithImpl<_$WorkerAffiliationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerAffiliationModelImplToJson(this);
  }
}

abstract class _WorkerAffiliationModel implements WorkerAffiliationModel {
  const factory _WorkerAffiliationModel({
    required final String id,
    final String? workerId,
    final String? workerFirstName,
    final String? workerLastName,
    final String? workerMobile,
    final String? workerType,
    required final String partnerId,
    final String? partnerBusinessName,
    final String? partnerMobile,
    final String? invitationId,
    final String affiliationStatus,
    final String? consentGivenAt,
    required final String affiliatedAt,
    final String? terminatedAt,
    final String? terminationReason,
  }) = _$WorkerAffiliationModelImpl;

  factory _WorkerAffiliationModel.fromJson(Map<String, dynamic> json) =
      _$WorkerAffiliationModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get workerId;
  @override
  String? get workerFirstName;
  @override
  String? get workerLastName;
  @override
  String? get workerMobile;
  @override
  String? get workerType;
  @override
  String get partnerId;
  @override
  String? get partnerBusinessName;
  @override
  String? get partnerMobile;
  @override
  String? get invitationId;
  @override
  String get affiliationStatus;
  @override
  String? get consentGivenAt;
  @override
  String get affiliatedAt;
  @override
  String? get terminatedAt;
  @override
  String? get terminationReason;

  /// Create a copy of WorkerAffiliationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerAffiliationModelImplCopyWith<_$WorkerAffiliationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WorkerAvailabilityModel _$WorkerAvailabilityModelFromJson(
  Map<String, dynamic> json,
) {
  return _WorkerAvailabilityModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerAvailabilityModel {
  String get id => throw _privateConstructorUsedError;
  String get workerId => throw _privateConstructorUsedError;
  bool get isOnline => throw _privateConstructorUsedError;
  bool get isBusy => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get currentLatitude => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toNullableDouble)
  double? get currentLongitude => throw _privateConstructorUsedError;
  String get lastHeartbeatAt => throw _privateConstructorUsedError;
  bool get isStale => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WorkerAvailabilityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerAvailabilityModelCopyWith<WorkerAvailabilityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerAvailabilityModelCopyWith<$Res> {
  factory $WorkerAvailabilityModelCopyWith(
    WorkerAvailabilityModel value,
    $Res Function(WorkerAvailabilityModel) then,
  ) = _$WorkerAvailabilityModelCopyWithImpl<$Res, WorkerAvailabilityModel>;
  @useResult
  $Res call({
    String id,
    String workerId,
    bool isOnline,
    bool isBusy,
    @JsonKey(fromJson: _toNullableDouble) double? currentLatitude,
    @JsonKey(fromJson: _toNullableDouble) double? currentLongitude,
    String lastHeartbeatAt,
    bool isStale,
    String updatedAt,
  });
}

/// @nodoc
class _$WorkerAvailabilityModelCopyWithImpl<
  $Res,
  $Val extends WorkerAvailabilityModel
>
    implements $WorkerAvailabilityModelCopyWith<$Res> {
  _$WorkerAvailabilityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = null,
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentLatitude = freezed,
    Object? currentLongitude = freezed,
    Object? lastHeartbeatAt = null,
    Object? isStale = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            workerId: null == workerId
                ? _value.workerId
                : workerId // ignore: cast_nullable_to_non_nullable
                      as String,
            isOnline: null == isOnline
                ? _value.isOnline
                : isOnline // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBusy: null == isBusy
                ? _value.isBusy
                : isBusy // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentLatitude: freezed == currentLatitude
                ? _value.currentLatitude
                : currentLatitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            currentLongitude: freezed == currentLongitude
                ? _value.currentLongitude
                : currentLongitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            lastHeartbeatAt: null == lastHeartbeatAt
                ? _value.lastHeartbeatAt
                : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                      as String,
            isStale: null == isStale
                ? _value.isStale
                : isStale // ignore: cast_nullable_to_non_nullable
                      as bool,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkerAvailabilityModelImplCopyWith<$Res>
    implements $WorkerAvailabilityModelCopyWith<$Res> {
  factory _$$WorkerAvailabilityModelImplCopyWith(
    _$WorkerAvailabilityModelImpl value,
    $Res Function(_$WorkerAvailabilityModelImpl) then,
  ) = __$$WorkerAvailabilityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String workerId,
    bool isOnline,
    bool isBusy,
    @JsonKey(fromJson: _toNullableDouble) double? currentLatitude,
    @JsonKey(fromJson: _toNullableDouble) double? currentLongitude,
    String lastHeartbeatAt,
    bool isStale,
    String updatedAt,
  });
}

/// @nodoc
class __$$WorkerAvailabilityModelImplCopyWithImpl<$Res>
    extends
        _$WorkerAvailabilityModelCopyWithImpl<
          $Res,
          _$WorkerAvailabilityModelImpl
        >
    implements _$$WorkerAvailabilityModelImplCopyWith<$Res> {
  __$$WorkerAvailabilityModelImplCopyWithImpl(
    _$WorkerAvailabilityModelImpl _value,
    $Res Function(_$WorkerAvailabilityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkerAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = null,
    Object? isOnline = null,
    Object? isBusy = null,
    Object? currentLatitude = freezed,
    Object? currentLongitude = freezed,
    Object? lastHeartbeatAt = null,
    Object? isStale = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$WorkerAvailabilityModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        workerId: null == workerId
            ? _value.workerId
            : workerId // ignore: cast_nullable_to_non_nullable
                  as String,
        isOnline: null == isOnline
            ? _value.isOnline
            : isOnline // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBusy: null == isBusy
            ? _value.isBusy
            : isBusy // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentLatitude: freezed == currentLatitude
            ? _value.currentLatitude
            : currentLatitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        currentLongitude: freezed == currentLongitude
            ? _value.currentLongitude
            : currentLongitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        lastHeartbeatAt: null == lastHeartbeatAt
            ? _value.lastHeartbeatAt
            : lastHeartbeatAt // ignore: cast_nullable_to_non_nullable
                  as String,
        isStale: null == isStale
            ? _value.isStale
            : isStale // ignore: cast_nullable_to_non_nullable
                  as bool,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerAvailabilityModelImpl implements _WorkerAvailabilityModel {
  const _$WorkerAvailabilityModelImpl({
    required this.id,
    required this.workerId,
    this.isOnline = false,
    this.isBusy = false,
    @JsonKey(fromJson: _toNullableDouble) this.currentLatitude,
    @JsonKey(fromJson: _toNullableDouble) this.currentLongitude,
    required this.lastHeartbeatAt,
    this.isStale = false,
    required this.updatedAt,
  });

  factory _$WorkerAvailabilityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerAvailabilityModelImplFromJson(json);

  @override
  final String id;
  @override
  final String workerId;
  @override
  @JsonKey()
  final bool isOnline;
  @override
  @JsonKey()
  final bool isBusy;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? currentLatitude;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  final double? currentLongitude;
  @override
  final String lastHeartbeatAt;
  @override
  @JsonKey()
  final bool isStale;
  @override
  final String updatedAt;

  @override
  String toString() {
    return 'WorkerAvailabilityModel(id: $id, workerId: $workerId, isOnline: $isOnline, isBusy: $isBusy, currentLatitude: $currentLatitude, currentLongitude: $currentLongitude, lastHeartbeatAt: $lastHeartbeatAt, isStale: $isStale, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerAvailabilityModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.isBusy, isBusy) || other.isBusy == isBusy) &&
            (identical(other.currentLatitude, currentLatitude) ||
                other.currentLatitude == currentLatitude) &&
            (identical(other.currentLongitude, currentLongitude) ||
                other.currentLongitude == currentLongitude) &&
            (identical(other.lastHeartbeatAt, lastHeartbeatAt) ||
                other.lastHeartbeatAt == lastHeartbeatAt) &&
            (identical(other.isStale, isStale) || other.isStale == isStale) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    workerId,
    isOnline,
    isBusy,
    currentLatitude,
    currentLongitude,
    lastHeartbeatAt,
    isStale,
    updatedAt,
  );

  /// Create a copy of WorkerAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerAvailabilityModelImplCopyWith<_$WorkerAvailabilityModelImpl>
  get copyWith =>
      __$$WorkerAvailabilityModelImplCopyWithImpl<
        _$WorkerAvailabilityModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerAvailabilityModelImplToJson(this);
  }
}

abstract class _WorkerAvailabilityModel implements WorkerAvailabilityModel {
  const factory _WorkerAvailabilityModel({
    required final String id,
    required final String workerId,
    final bool isOnline,
    final bool isBusy,
    @JsonKey(fromJson: _toNullableDouble) final double? currentLatitude,
    @JsonKey(fromJson: _toNullableDouble) final double? currentLongitude,
    required final String lastHeartbeatAt,
    final bool isStale,
    required final String updatedAt,
  }) = _$WorkerAvailabilityModelImpl;

  factory _WorkerAvailabilityModel.fromJson(Map<String, dynamic> json) =
      _$WorkerAvailabilityModelImpl.fromJson;

  @override
  String get id;
  @override
  String get workerId;
  @override
  bool get isOnline;
  @override
  bool get isBusy;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get currentLatitude;
  @override
  @JsonKey(fromJson: _toNullableDouble)
  double? get currentLongitude;
  @override
  String get lastHeartbeatAt;
  @override
  bool get isStale;
  @override
  String get updatedAt;

  /// Create a copy of WorkerAvailabilityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerAvailabilityModelImplCopyWith<_$WorkerAvailabilityModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

VerificationQueueSummary _$VerificationQueueSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _VerificationQueueSummary.fromJson(json);
}

/// @nodoc
mixin _$VerificationQueueSummary {
  int get pendingPartners => throw _privateConstructorUsedError;
  int get pendingVehicles => throw _privateConstructorUsedError;
  int get pendingDrivers => throw _privateConstructorUsedError;
  int get pendingWorkers => throw _privateConstructorUsedError;
  int get totalPending => throw _privateConstructorUsedError;

  /// Serializes this VerificationQueueSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VerificationQueueSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VerificationQueueSummaryCopyWith<VerificationQueueSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerificationQueueSummaryCopyWith<$Res> {
  factory $VerificationQueueSummaryCopyWith(
    VerificationQueueSummary value,
    $Res Function(VerificationQueueSummary) then,
  ) = _$VerificationQueueSummaryCopyWithImpl<$Res, VerificationQueueSummary>;
  @useResult
  $Res call({
    int pendingPartners,
    int pendingVehicles,
    int pendingDrivers,
    int pendingWorkers,
    int totalPending,
  });
}

/// @nodoc
class _$VerificationQueueSummaryCopyWithImpl<
  $Res,
  $Val extends VerificationQueueSummary
>
    implements $VerificationQueueSummaryCopyWith<$Res> {
  _$VerificationQueueSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VerificationQueueSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingPartners = null,
    Object? pendingVehicles = null,
    Object? pendingDrivers = null,
    Object? pendingWorkers = null,
    Object? totalPending = null,
  }) {
    return _then(
      _value.copyWith(
            pendingPartners: null == pendingPartners
                ? _value.pendingPartners
                : pendingPartners // ignore: cast_nullable_to_non_nullable
                      as int,
            pendingVehicles: null == pendingVehicles
                ? _value.pendingVehicles
                : pendingVehicles // ignore: cast_nullable_to_non_nullable
                      as int,
            pendingDrivers: null == pendingDrivers
                ? _value.pendingDrivers
                : pendingDrivers // ignore: cast_nullable_to_non_nullable
                      as int,
            pendingWorkers: null == pendingWorkers
                ? _value.pendingWorkers
                : pendingWorkers // ignore: cast_nullable_to_non_nullable
                      as int,
            totalPending: null == totalPending
                ? _value.totalPending
                : totalPending // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VerificationQueueSummaryImplCopyWith<$Res>
    implements $VerificationQueueSummaryCopyWith<$Res> {
  factory _$$VerificationQueueSummaryImplCopyWith(
    _$VerificationQueueSummaryImpl value,
    $Res Function(_$VerificationQueueSummaryImpl) then,
  ) = __$$VerificationQueueSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int pendingPartners,
    int pendingVehicles,
    int pendingDrivers,
    int pendingWorkers,
    int totalPending,
  });
}

/// @nodoc
class __$$VerificationQueueSummaryImplCopyWithImpl<$Res>
    extends
        _$VerificationQueueSummaryCopyWithImpl<
          $Res,
          _$VerificationQueueSummaryImpl
        >
    implements _$$VerificationQueueSummaryImplCopyWith<$Res> {
  __$$VerificationQueueSummaryImplCopyWithImpl(
    _$VerificationQueueSummaryImpl _value,
    $Res Function(_$VerificationQueueSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VerificationQueueSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingPartners = null,
    Object? pendingVehicles = null,
    Object? pendingDrivers = null,
    Object? pendingWorkers = null,
    Object? totalPending = null,
  }) {
    return _then(
      _$VerificationQueueSummaryImpl(
        pendingPartners: null == pendingPartners
            ? _value.pendingPartners
            : pendingPartners // ignore: cast_nullable_to_non_nullable
                  as int,
        pendingVehicles: null == pendingVehicles
            ? _value.pendingVehicles
            : pendingVehicles // ignore: cast_nullable_to_non_nullable
                  as int,
        pendingDrivers: null == pendingDrivers
            ? _value.pendingDrivers
            : pendingDrivers // ignore: cast_nullable_to_non_nullable
                  as int,
        pendingWorkers: null == pendingWorkers
            ? _value.pendingWorkers
            : pendingWorkers // ignore: cast_nullable_to_non_nullable
                  as int,
        totalPending: null == totalPending
            ? _value.totalPending
            : totalPending // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VerificationQueueSummaryImpl implements _VerificationQueueSummary {
  const _$VerificationQueueSummaryImpl({
    this.pendingPartners = 0,
    this.pendingVehicles = 0,
    this.pendingDrivers = 0,
    this.pendingWorkers = 0,
    this.totalPending = 0,
  });

  factory _$VerificationQueueSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerificationQueueSummaryImplFromJson(json);

  @override
  @JsonKey()
  final int pendingPartners;
  @override
  @JsonKey()
  final int pendingVehicles;
  @override
  @JsonKey()
  final int pendingDrivers;
  @override
  @JsonKey()
  final int pendingWorkers;
  @override
  @JsonKey()
  final int totalPending;

  @override
  String toString() {
    return 'VerificationQueueSummary(pendingPartners: $pendingPartners, pendingVehicles: $pendingVehicles, pendingDrivers: $pendingDrivers, pendingWorkers: $pendingWorkers, totalPending: $totalPending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerificationQueueSummaryImpl &&
            (identical(other.pendingPartners, pendingPartners) ||
                other.pendingPartners == pendingPartners) &&
            (identical(other.pendingVehicles, pendingVehicles) ||
                other.pendingVehicles == pendingVehicles) &&
            (identical(other.pendingDrivers, pendingDrivers) ||
                other.pendingDrivers == pendingDrivers) &&
            (identical(other.pendingWorkers, pendingWorkers) ||
                other.pendingWorkers == pendingWorkers) &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    pendingPartners,
    pendingVehicles,
    pendingDrivers,
    pendingWorkers,
    totalPending,
  );

  /// Create a copy of VerificationQueueSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerificationQueueSummaryImplCopyWith<_$VerificationQueueSummaryImpl>
  get copyWith =>
      __$$VerificationQueueSummaryImplCopyWithImpl<
        _$VerificationQueueSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerificationQueueSummaryImplToJson(this);
  }
}

abstract class _VerificationQueueSummary implements VerificationQueueSummary {
  const factory _VerificationQueueSummary({
    final int pendingPartners,
    final int pendingVehicles,
    final int pendingDrivers,
    final int pendingWorkers,
    final int totalPending,
  }) = _$VerificationQueueSummaryImpl;

  factory _VerificationQueueSummary.fromJson(Map<String, dynamic> json) =
      _$VerificationQueueSummaryImpl.fromJson;

  @override
  int get pendingPartners;
  @override
  int get pendingVehicles;
  @override
  int get pendingDrivers;
  @override
  int get pendingWorkers;
  @override
  int get totalPending;

  /// Create a copy of VerificationQueueSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerificationQueueSummaryImplCopyWith<_$VerificationQueueSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

KycDocumentTypeModel _$KycDocumentTypeModelFromJson(Map<String, dynamic> json) {
  return _KycDocumentTypeModel.fromJson(json);
}

/// @nodoc
mixin _$KycDocumentTypeModel {
  String get id => throw _privateConstructorUsedError;
  String get typeCode => throw _privateConstructorUsedError;
  String get typeName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  bool get requiresExpiryDate => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this KycDocumentTypeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of KycDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KycDocumentTypeModelCopyWith<KycDocumentTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KycDocumentTypeModelCopyWith<$Res> {
  factory $KycDocumentTypeModelCopyWith(
    KycDocumentTypeModel value,
    $Res Function(KycDocumentTypeModel) then,
  ) = _$KycDocumentTypeModelCopyWithImpl<$Res, KycDocumentTypeModel>;
  @useResult
  $Res call({
    String id,
    String typeCode,
    String typeName,
    String? description,
    bool requiresExpiryDate,
    bool isActive,
  });
}

/// @nodoc
class _$KycDocumentTypeModelCopyWithImpl<
  $Res,
  $Val extends KycDocumentTypeModel
>
    implements $KycDocumentTypeModelCopyWith<$Res> {
  _$KycDocumentTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KycDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? typeCode = null,
    Object? typeName = null,
    Object? description = freezed,
    Object? requiresExpiryDate = null,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            typeCode: null == typeCode
                ? _value.typeCode
                : typeCode // ignore: cast_nullable_to_non_nullable
                      as String,
            typeName: null == typeName
                ? _value.typeName
                : typeName // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            requiresExpiryDate: null == requiresExpiryDate
                ? _value.requiresExpiryDate
                : requiresExpiryDate // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KycDocumentTypeModelImplCopyWith<$Res>
    implements $KycDocumentTypeModelCopyWith<$Res> {
  factory _$$KycDocumentTypeModelImplCopyWith(
    _$KycDocumentTypeModelImpl value,
    $Res Function(_$KycDocumentTypeModelImpl) then,
  ) = __$$KycDocumentTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String typeCode,
    String typeName,
    String? description,
    bool requiresExpiryDate,
    bool isActive,
  });
}

/// @nodoc
class __$$KycDocumentTypeModelImplCopyWithImpl<$Res>
    extends _$KycDocumentTypeModelCopyWithImpl<$Res, _$KycDocumentTypeModelImpl>
    implements _$$KycDocumentTypeModelImplCopyWith<$Res> {
  __$$KycDocumentTypeModelImplCopyWithImpl(
    _$KycDocumentTypeModelImpl _value,
    $Res Function(_$KycDocumentTypeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KycDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? typeCode = null,
    Object? typeName = null,
    Object? description = freezed,
    Object? requiresExpiryDate = null,
    Object? isActive = null,
  }) {
    return _then(
      _$KycDocumentTypeModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        typeCode: null == typeCode
            ? _value.typeCode
            : typeCode // ignore: cast_nullable_to_non_nullable
                  as String,
        typeName: null == typeName
            ? _value.typeName
            : typeName // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        requiresExpiryDate: null == requiresExpiryDate
            ? _value.requiresExpiryDate
            : requiresExpiryDate // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$KycDocumentTypeModelImpl implements _KycDocumentTypeModel {
  const _$KycDocumentTypeModelImpl({
    required this.id,
    required this.typeCode,
    required this.typeName,
    this.description,
    this.requiresExpiryDate = false,
    this.isActive = true,
  });

  factory _$KycDocumentTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KycDocumentTypeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String typeCode;
  @override
  final String typeName;
  @override
  final String? description;
  @override
  @JsonKey()
  final bool requiresExpiryDate;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'KycDocumentTypeModel(id: $id, typeCode: $typeCode, typeName: $typeName, description: $description, requiresExpiryDate: $requiresExpiryDate, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KycDocumentTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.typeCode, typeCode) ||
                other.typeCode == typeCode) &&
            (identical(other.typeName, typeName) ||
                other.typeName == typeName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.requiresExpiryDate, requiresExpiryDate) ||
                other.requiresExpiryDate == requiresExpiryDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    typeCode,
    typeName,
    description,
    requiresExpiryDate,
    isActive,
  );

  /// Create a copy of KycDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KycDocumentTypeModelImplCopyWith<_$KycDocumentTypeModelImpl>
  get copyWith =>
      __$$KycDocumentTypeModelImplCopyWithImpl<_$KycDocumentTypeModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$KycDocumentTypeModelImplToJson(this);
  }
}

abstract class _KycDocumentTypeModel implements KycDocumentTypeModel {
  const factory _KycDocumentTypeModel({
    required final String id,
    required final String typeCode,
    required final String typeName,
    final String? description,
    final bool requiresExpiryDate,
    final bool isActive,
  }) = _$KycDocumentTypeModelImpl;

  factory _KycDocumentTypeModel.fromJson(Map<String, dynamic> json) =
      _$KycDocumentTypeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get typeCode;
  @override
  String get typeName;
  @override
  String? get description;
  @override
  bool get requiresExpiryDate;
  @override
  bool get isActive;

  /// Create a copy of KycDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KycDocumentTypeModelImplCopyWith<_$KycDocumentTypeModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

KycRequirementRuleModel _$KycRequirementRuleModelFromJson(
  Map<String, dynamic> json,
) {
  return _KycRequirementRuleModel.fromJson(json);
}

/// @nodoc
mixin _$KycRequirementRuleModel {
  String get id => throw _privateConstructorUsedError;
  String get roleName => throw _privateConstructorUsedError;
  String get profileType => throw _privateConstructorUsedError;
  String get documentTypeId => throw _privateConstructorUsedError;
  String get documentTypeCode => throw _privateConstructorUsedError;
  String get documentTypeName => throw _privateConstructorUsedError;
  bool get isMandatory => throw _privateConstructorUsedError;
  int? get validityDays => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this KycRequirementRuleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of KycRequirementRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KycRequirementRuleModelCopyWith<KycRequirementRuleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KycRequirementRuleModelCopyWith<$Res> {
  factory $KycRequirementRuleModelCopyWith(
    KycRequirementRuleModel value,
    $Res Function(KycRequirementRuleModel) then,
  ) = _$KycRequirementRuleModelCopyWithImpl<$Res, KycRequirementRuleModel>;
  @useResult
  $Res call({
    String id,
    String roleName,
    String profileType,
    String documentTypeId,
    String documentTypeCode,
    String documentTypeName,
    bool isMandatory,
    int? validityDays,
    bool isActive,
  });
}

/// @nodoc
class _$KycRequirementRuleModelCopyWithImpl<
  $Res,
  $Val extends KycRequirementRuleModel
>
    implements $KycRequirementRuleModelCopyWith<$Res> {
  _$KycRequirementRuleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KycRequirementRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? roleName = null,
    Object? profileType = null,
    Object? documentTypeId = null,
    Object? documentTypeCode = null,
    Object? documentTypeName = null,
    Object? isMandatory = null,
    Object? validityDays = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            roleName: null == roleName
                ? _value.roleName
                : roleName // ignore: cast_nullable_to_non_nullable
                      as String,
            profileType: null == profileType
                ? _value.profileType
                : profileType // ignore: cast_nullable_to_non_nullable
                      as String,
            documentTypeId: null == documentTypeId
                ? _value.documentTypeId
                : documentTypeId // ignore: cast_nullable_to_non_nullable
                      as String,
            documentTypeCode: null == documentTypeCode
                ? _value.documentTypeCode
                : documentTypeCode // ignore: cast_nullable_to_non_nullable
                      as String,
            documentTypeName: null == documentTypeName
                ? _value.documentTypeName
                : documentTypeName // ignore: cast_nullable_to_non_nullable
                      as String,
            isMandatory: null == isMandatory
                ? _value.isMandatory
                : isMandatory // ignore: cast_nullable_to_non_nullable
                      as bool,
            validityDays: freezed == validityDays
                ? _value.validityDays
                : validityDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$KycRequirementRuleModelImplCopyWith<$Res>
    implements $KycRequirementRuleModelCopyWith<$Res> {
  factory _$$KycRequirementRuleModelImplCopyWith(
    _$KycRequirementRuleModelImpl value,
    $Res Function(_$KycRequirementRuleModelImpl) then,
  ) = __$$KycRequirementRuleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String roleName,
    String profileType,
    String documentTypeId,
    String documentTypeCode,
    String documentTypeName,
    bool isMandatory,
    int? validityDays,
    bool isActive,
  });
}

/// @nodoc
class __$$KycRequirementRuleModelImplCopyWithImpl<$Res>
    extends
        _$KycRequirementRuleModelCopyWithImpl<
          $Res,
          _$KycRequirementRuleModelImpl
        >
    implements _$$KycRequirementRuleModelImplCopyWith<$Res> {
  __$$KycRequirementRuleModelImplCopyWithImpl(
    _$KycRequirementRuleModelImpl _value,
    $Res Function(_$KycRequirementRuleModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KycRequirementRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? roleName = null,
    Object? profileType = null,
    Object? documentTypeId = null,
    Object? documentTypeCode = null,
    Object? documentTypeName = null,
    Object? isMandatory = null,
    Object? validityDays = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$KycRequirementRuleModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        roleName: null == roleName
            ? _value.roleName
            : roleName // ignore: cast_nullable_to_non_nullable
                  as String,
        profileType: null == profileType
            ? _value.profileType
            : profileType // ignore: cast_nullable_to_non_nullable
                  as String,
        documentTypeId: null == documentTypeId
            ? _value.documentTypeId
            : documentTypeId // ignore: cast_nullable_to_non_nullable
                  as String,
        documentTypeCode: null == documentTypeCode
            ? _value.documentTypeCode
            : documentTypeCode // ignore: cast_nullable_to_non_nullable
                  as String,
        documentTypeName: null == documentTypeName
            ? _value.documentTypeName
            : documentTypeName // ignore: cast_nullable_to_non_nullable
                  as String,
        isMandatory: null == isMandatory
            ? _value.isMandatory
            : isMandatory // ignore: cast_nullable_to_non_nullable
                  as bool,
        validityDays: freezed == validityDays
            ? _value.validityDays
            : validityDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$KycRequirementRuleModelImpl implements _KycRequirementRuleModel {
  const _$KycRequirementRuleModelImpl({
    required this.id,
    required this.roleName,
    required this.profileType,
    required this.documentTypeId,
    required this.documentTypeCode,
    required this.documentTypeName,
    this.isMandatory = true,
    this.validityDays,
    this.isActive = true,
  });

  factory _$KycRequirementRuleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KycRequirementRuleModelImplFromJson(json);

  @override
  final String id;
  @override
  final String roleName;
  @override
  final String profileType;
  @override
  final String documentTypeId;
  @override
  final String documentTypeCode;
  @override
  final String documentTypeName;
  @override
  @JsonKey()
  final bool isMandatory;
  @override
  final int? validityDays;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'KycRequirementRuleModel(id: $id, roleName: $roleName, profileType: $profileType, documentTypeId: $documentTypeId, documentTypeCode: $documentTypeCode, documentTypeName: $documentTypeName, isMandatory: $isMandatory, validityDays: $validityDays, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KycRequirementRuleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.profileType, profileType) ||
                other.profileType == profileType) &&
            (identical(other.documentTypeId, documentTypeId) ||
                other.documentTypeId == documentTypeId) &&
            (identical(other.documentTypeCode, documentTypeCode) ||
                other.documentTypeCode == documentTypeCode) &&
            (identical(other.documentTypeName, documentTypeName) ||
                other.documentTypeName == documentTypeName) &&
            (identical(other.isMandatory, isMandatory) ||
                other.isMandatory == isMandatory) &&
            (identical(other.validityDays, validityDays) ||
                other.validityDays == validityDays) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    roleName,
    profileType,
    documentTypeId,
    documentTypeCode,
    documentTypeName,
    isMandatory,
    validityDays,
    isActive,
  );

  /// Create a copy of KycRequirementRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KycRequirementRuleModelImplCopyWith<_$KycRequirementRuleModelImpl>
  get copyWith =>
      __$$KycRequirementRuleModelImplCopyWithImpl<
        _$KycRequirementRuleModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KycRequirementRuleModelImplToJson(this);
  }
}

abstract class _KycRequirementRuleModel implements KycRequirementRuleModel {
  const factory _KycRequirementRuleModel({
    required final String id,
    required final String roleName,
    required final String profileType,
    required final String documentTypeId,
    required final String documentTypeCode,
    required final String documentTypeName,
    final bool isMandatory,
    final int? validityDays,
    final bool isActive,
  }) = _$KycRequirementRuleModelImpl;

  factory _KycRequirementRuleModel.fromJson(Map<String, dynamic> json) =
      _$KycRequirementRuleModelImpl.fromJson;

  @override
  String get id;
  @override
  String get roleName;
  @override
  String get profileType;
  @override
  String get documentTypeId;
  @override
  String get documentTypeCode;
  @override
  String get documentTypeName;
  @override
  bool get isMandatory;
  @override
  int? get validityDays;
  @override
  bool get isActive;

  /// Create a copy of KycRequirementRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KycRequirementRuleModelImplCopyWith<_$KycRequirementRuleModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PermissionModel _$PermissionModelFromJson(Map<String, dynamic> json) {
  return _PermissionModel.fromJson(json);
}

/// @nodoc
mixin _$PermissionModel {
  String get id => throw _privateConstructorUsedError;
  String get permissionCode => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this PermissionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PermissionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PermissionModelCopyWith<PermissionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PermissionModelCopyWith<$Res> {
  factory $PermissionModelCopyWith(
    PermissionModel value,
    $Res Function(PermissionModel) then,
  ) = _$PermissionModelCopyWithImpl<$Res, PermissionModel>;
  @useResult
  $Res call({String id, String permissionCode, String? description});
}

/// @nodoc
class _$PermissionModelCopyWithImpl<$Res, $Val extends PermissionModel>
    implements $PermissionModelCopyWith<$Res> {
  _$PermissionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PermissionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? permissionCode = null,
    Object? description = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            permissionCode: null == permissionCode
                ? _value.permissionCode
                : permissionCode // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PermissionModelImplCopyWith<$Res>
    implements $PermissionModelCopyWith<$Res> {
  factory _$$PermissionModelImplCopyWith(
    _$PermissionModelImpl value,
    $Res Function(_$PermissionModelImpl) then,
  ) = __$$PermissionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String permissionCode, String? description});
}

/// @nodoc
class __$$PermissionModelImplCopyWithImpl<$Res>
    extends _$PermissionModelCopyWithImpl<$Res, _$PermissionModelImpl>
    implements _$$PermissionModelImplCopyWith<$Res> {
  __$$PermissionModelImplCopyWithImpl(
    _$PermissionModelImpl _value,
    $Res Function(_$PermissionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PermissionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? permissionCode = null,
    Object? description = freezed,
  }) {
    return _then(
      _$PermissionModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        permissionCode: null == permissionCode
            ? _value.permissionCode
            : permissionCode // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PermissionModelImpl implements _PermissionModel {
  const _$PermissionModelImpl({
    required this.id,
    required this.permissionCode,
    this.description,
  });

  factory _$PermissionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PermissionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String permissionCode;
  @override
  final String? description;

  @override
  String toString() {
    return 'PermissionModel(id: $id, permissionCode: $permissionCode, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PermissionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.permissionCode, permissionCode) ||
                other.permissionCode == permissionCode) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, permissionCode, description);

  /// Create a copy of PermissionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PermissionModelImplCopyWith<_$PermissionModelImpl> get copyWith =>
      __$$PermissionModelImplCopyWithImpl<_$PermissionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PermissionModelImplToJson(this);
  }
}

abstract class _PermissionModel implements PermissionModel {
  const factory _PermissionModel({
    required final String id,
    required final String permissionCode,
    final String? description,
  }) = _$PermissionModelImpl;

  factory _PermissionModel.fromJson(Map<String, dynamic> json) =
      _$PermissionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get permissionCode;
  @override
  String? get description;

  /// Create a copy of PermissionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PermissionModelImplCopyWith<_$PermissionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
