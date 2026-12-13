import 'package:vendor_app/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_models.freezed.dart';
part 'vendor_models.g.dart';

double? _toNullableDouble(Object? v) =>
    v == null ? null : (v is num ? v.toDouble() : double.tryParse(v.toString()));

// ============================================================================
// Partner Models
// ============================================================================

@freezed
class PartnerAvailabilityInfo with _$PartnerAvailabilityInfo {
  const factory PartnerAvailabilityInfo({
    @Default(false) bool isOnline,
    @Default(false) bool isBusy,
    String? currentBookingId,
    String? lastHeartbeatAt,
  }) = _PartnerAvailabilityInfo;

  factory PartnerAvailabilityInfo.fromJson(Map<String, dynamic> json) =>
      _$PartnerAvailabilityInfoFromJson(json);
}

@freezed
class PartnerProfileModel with _$PartnerProfileModel {
  const factory PartnerProfileModel({
    required String id,
    required String userId,
    @Default('INDIVIDUAL') String profileType,
    required String legalName,
    String? businessName,
    String? businessDescription,
    @Default(0) int experienceYears,
    @Default('PENDING') String approvalStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    @Default(0) int documentsCount,
    @Default(0) int skillsCount,
    @Default(0) int serviceAreasCount,
    PartnerAvailabilityInfo? availability,
    String? createdAt,
    String? updatedAt,
  }) = _PartnerProfileModel;

  factory PartnerProfileModel.fromJson(Map<String, dynamic> json) =>
      _$PartnerProfileModelFromJson(json);
}

@freezed
class PartnerDocumentModel with _$PartnerDocumentModel {
  const factory PartnerDocumentModel({
    required String id,
    String? partnerId,
    required String documentType,
    String? documentStorageKey,
    @Default('PENDING') String verificationStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    required String uploadedAt,
  }) = _PartnerDocumentModel;

  factory PartnerDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$PartnerDocumentModelFromJson(json);
}

@freezed
class PartnerSkillModel with _$PartnerSkillModel {
  const factory PartnerSkillModel({
    required String id,
    String? partnerId,
    required String serviceCategoryId,
    String? categoryName,
    String? categoryCode,
    @Default(0) int experienceYears,
    @Default('PENDING') String verificationStatus,
    @Default(true) bool isActive,
    String? createdAt,
  }) = _PartnerSkillModel;

  factory PartnerSkillModel.fromJson(Map<String, dynamic> json) =>
      _$PartnerSkillModelFromJson(json);
}

@freezed
class PartnerServiceAreaModel with _$PartnerServiceAreaModel {
  const factory PartnerServiceAreaModel({
    required String id,
    String? partnerId,
    required String cityId,
    String? cityName,
    String? areaId,
    String? areaName,
    @Default('CITY') String coverageType,
    @JsonKey(fromJson: _toNullableDouble) double? serviceRadiusKm,
    @Default(true) bool isActive,
    String? createdAt,
  }) = _PartnerServiceAreaModel;

  factory PartnerServiceAreaModel.fromJson(Map<String, dynamic> json) =>
      _$PartnerServiceAreaModelFromJson(json);
}

// ============================================================================
// Vehicle Fleet Models
// ============================================================================

@freezed
class VehicleOwnershipInfo with _$VehicleOwnershipInfo {
  const factory VehicleOwnershipInfo({
    required String ownershipType,
    String? ownerName,
    @Default('ACTIVE') String ownershipStatus,
    @Default(false) bool isPrimary,
    String? assignedAt,
    String? unassignedAt,
  }) = _VehicleOwnershipInfo;

  factory VehicleOwnershipInfo.fromJson(Map<String, dynamic> json) =>
      _$VehicleOwnershipInfoFromJson(json);
}

@freezed
class VehicleEligibilityInfo with _$VehicleEligibilityInfo {
  const factory VehicleEligibilityInfo({
    @Default(false) bool isOperational,
    @Default(false) bool canAcceptBookings,
    @Default(<String>[]) List<String> reasons,
  }) = _VehicleEligibilityInfo;

  factory VehicleEligibilityInfo.fromJson(Map<String, dynamic> json) =>
      _$VehicleEligibilityInfoFromJson(json);
}

@freezed
class VehicleDocumentModel with _$VehicleDocumentModel {
  const factory VehicleDocumentModel({
    required String id,
    required String vehicleId,
    required String documentType,
    String? documentStorageKey,
    String? expiryDate,
    @Default('PENDING') String verificationStatus,
    String? rejectionReason,
    String? reviewedBy,
    String? reviewedAt,
    required String uploadedAt,
    @Default(false) bool isExpired,
    @Default(false) bool isExpiringSoon,
    @Default(-1) int daysRemaining,
  }) = _VehicleDocumentModel;

  factory VehicleDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleDocumentModelFromJson(json);
}

@freezed
class VehicleModel with _$VehicleModel {
  const factory VehicleModel({
    required String id,
    String? vehicleTypeId,
    VehicleTypeModel? vehicleType,
    required String registrationNumber,
    String? make,
    String? model,
    int? manufacturingYear,
    String? rcNumber,
    @Default('PENDING') String verificationStatus,
    String? rejectionReason,
    @Default(true) bool isActive,
    @Default(false) bool isPrimary,
    @Default(false) bool operationalStatus,
    @Default(false) bool hasExpiredDocuments,
    VehicleOwnershipInfo? ownership,
    VehicleEligibilityInfo? operationalEligibility,
    @Default(<VehicleDocumentModel>[]) List<VehicleDocumentModel> documents,
    String? createdAt,
    String? updatedAt,
  }) = _VehicleModel;

  factory VehicleModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleModelFromJson(json);
}

// ============================================================================
// Driver Models
// ============================================================================

@freezed
class DriverKycCompliance with _$DriverKycCompliance {
  const factory DriverKycCompliance({
    @Default(false) bool isValid,
    @Default(<String>[]) List<String> missingTypes,
    @Default(<String>[]) List<String> unverifiedTypes,
    @Default(<String>[]) List<String> expiredTypes,
    @Default(<String>[]) List<String> expiringSoonTypes,
    @Default(<String>[]) List<String> incompatibleLicenceClasses,
    @Default(<String>[]) List<String> reasons,
  }) = _DriverKycCompliance;

  factory DriverKycCompliance.fromJson(Map<String, dynamic> json) =>
      _$DriverKycComplianceFromJson(json);
}

@freezed
class DriverProfileModel with _$DriverProfileModel {
  const factory DriverProfileModel({
    required String id,
    required String userId,
    required String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? bio,
    @Default(0) int experienceYears,
    String? licenceNumber,
    @Default(<String>[]) List<String> licenceClasses,
    String? licenceExpiryDate,
    String? issuingAuthority,
    @Default('DRAFT') String submissionStatus,
    @Default('PENDING') String approvalStatus,
    @Default(false) bool isSuspended,
    String? rejectionReason,
    String? createdAt,
    String? updatedAt,
    @Default(<String>[]) List<String> roles,
    DriverKycCompliance? kycCompliance,
  }) = _DriverProfileModel;

  factory DriverProfileModel.fromJson(Map<String, dynamic> json) =>
      _$DriverProfileModelFromJson(json);
}

@freezed
class DriverDocumentModel with _$DriverDocumentModel {
  const factory DriverDocumentModel({
    required String id,
    String? driverId,
    required String documentType,
    String? documentNumber,
    @Default('PENDING') String verificationStatus,
    String? rejectionReason,
    String? expiryDate,
    required String uploadedAt,
    @Default(true) bool isLatest,
    @Default(false) bool isExpired,
    @Default(false) bool isExpiringSoon,
    @Default(-1) int daysRemaining,
    @Default(true) bool hasFile,
  }) = _DriverDocumentModel;

  factory DriverDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DriverDocumentModelFromJson(json);
}

@freezed
class DriverInvitationModel with _$DriverInvitationModel {
  const factory DriverInvitationModel({
    required String id,
    required String partnerId,
    String? partnerName,
    String? partnerBusinessName,
    required String invitedMobile,
    String? driverName,
    String? driverUserId,
    @Default('PENDING') String invitationStatus,
    String? notes,
    required String expiresAt,
    String? respondedAt,
    String? rejectionReason,
    String? revokedAt,
    String? createdAt,
    @Default(false) bool isExpired,
    String? invitationToken,
  }) = _DriverInvitationModel;

  factory DriverInvitationModel.fromJson(Map<String, dynamic> json) =>
      _$DriverInvitationModelFromJson(json);
}

@freezed
class DriverAffiliationModel with _$DriverAffiliationModel {
  const factory DriverAffiliationModel({
    required String id,
    required String driverId,
    String? driverName,
    String? driverMobile,
    required String partnerId,
    String? partnerBusinessName,
    String? partnerMobile,
    String? invitationId,
    @Default('ACTIVE') String affiliationStatus,
    required String affiliatedAt,
    String? terminatedAt,
    String? terminationReason,
  }) = _DriverAffiliationModel;

  factory DriverAffiliationModel.fromJson(Map<String, dynamic> json) =>
      _$DriverAffiliationModelFromJson(json);
}

@freezed
class DriverAssignmentModel with _$DriverAssignmentModel {
  const factory DriverAssignmentModel({
    required String id,
    required String driverId,
    String? driverName,
    String? driverMobile,
    required String vehicleId,
    String? registrationNumber,
    String? vehicleTypeCode,
    required String partnerId,
    String? partnerBusinessName,
    required String assignmentStatus,
    required String startTime,
    String? endTime,
    String? actualStartTime,
    String? actualEndTime,
    String? notes,
    String? cancellationReason,
    String? cancelledBy,
    String? cancelledAt,
    required String createdAt,
    required String updatedAt,
  }) = _DriverAssignmentModel;

  factory DriverAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$DriverAssignmentModelFromJson(json);
}

@freezed
class DriverAvailabilityModel with _$DriverAvailabilityModel {
  const factory DriverAvailabilityModel({
    required String driverId,
    @Default(false) bool isOnline,
    @Default(false) bool isBusy,
    String? currentAssignmentId,
    required String lastHeartbeatAt,
  }) = _DriverAvailabilityModel;

  factory DriverAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$DriverAvailabilityModelFromJson(json);
}

// ============================================================================
// Worker Models
// ============================================================================

@freezed
class WorkerKycCompliance with _$WorkerKycCompliance {
  const factory WorkerKycCompliance({
    @Default(false) bool isValid,
    @Default(<String>[]) List<String> missingDocuments,
    @Default(<String>[]) List<String> unverifiedDocuments,
    @Default(<String>[]) List<String> expiredDocuments,
    @Default(<String>[]) List<String> expiringSoonDocuments,
    @Default(<String>[]) List<String> missingSkills,
    @Default(<String>[]) List<String> unverifiedSkills,
    @Default(<String>[]) List<String> reasons,
  }) = _WorkerKycCompliance;

  factory WorkerKycCompliance.fromJson(Map<String, dynamic> json) =>
      _$WorkerKycComplianceFromJson(json);
}

@freezed
class WorkerProfileModel with _$WorkerProfileModel {
  const factory WorkerProfileModel({
    required String id,
    required String userId,
    required String firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
    String? bio,
    @Default('HELPER') String workerType,
    @Default(0) int experienceYears,
    String? primaryCityId,
    String? primaryCityName,
    @Default('DRAFT') String submissionStatus,
    @Default('PENDING') String approvalStatus,
    @Default(false) bool isSuspended,
    String? rejectionReason,
    String? createdAt,
    String? updatedAt,
    @Default(<String>[]) List<String> roles,
    WorkerKycCompliance? kycCompliance,
  }) = _WorkerProfileModel;

  factory WorkerProfileModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerProfileModelFromJson(json);
}

@freezed
class WorkerStatusSummary with _$WorkerStatusSummary {
  const factory WorkerStatusSummary({
    required String workerId,
    required String submissionStatus,
    required String approvalStatus,
    required String workerType,
    @Default(false) bool isSuspended,
    String? rejectionReason,
    @Default(false) bool isReadyForSubmission,
    WorkerKycCompliance? kycCompliance,
  }) = _WorkerStatusSummary;

  factory WorkerStatusSummary.fromJson(Map<String, dynamic> json) =>
      _$WorkerStatusSummaryFromJson(json);
}

@freezed
class WorkerDocumentModel with _$WorkerDocumentModel {
  const factory WorkerDocumentModel({
    required String id,
    String? workerId,
    required String documentType,
    @Default('PENDING') String verificationStatus,
    String? rejectionReason,
    String? expiryDate,
    required String uploadedAt,
    @Default(true) bool isLatest,
    @Default(false) bool isExpired,
    @Default(false) bool isExpiringSoon,
    @Default(-1) int daysRemaining,
    @Default(true) bool hasFile,
  }) = _WorkerDocumentModel;

  factory WorkerDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerDocumentModelFromJson(json);
}

@freezed
class WorkerSkillModel with _$WorkerSkillModel {
  const factory WorkerSkillModel({
    required String id,
    String? workerId,
    required String serviceCategoryId,
    String? serviceCategoryName,
    String? serviceCategoryCode,
    String? categoryName,
    String? categoryCode,
    @Default(0) int experienceYears,
    @Default('PENDING') String verificationStatus,
    String? rejectionReason,
    @Default(true) bool isActive,
  }) = _WorkerSkillModel;

  factory WorkerSkillModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerSkillModelFromJson(json);
}

@freezed
class WorkerInvitationModel with _$WorkerInvitationModel {
  const factory WorkerInvitationModel({
    required String id,
    required String partnerId,
    String? partnerBusinessName,
    required String invitedMobile,
    String? workerName,
    String? workerUserId,
    @Default('PENDING') String invitationStatus,
    String? proposedRole,
    String? notes,
    required String expiresAt,
    String? respondedAt,
    String? rejectionReason,
    String? revokedAt,
    @Default(0) int resendCount,
    String? createdAt,
    @Default(false) bool isExpired,
    String? invitationToken,
  }) = _WorkerInvitationModel;

  factory WorkerInvitationModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerInvitationModelFromJson(json);
}

@freezed
class WorkerAffiliationModel with _$WorkerAffiliationModel {
  const factory WorkerAffiliationModel({
    required String id,
    String? workerId,
    String? workerFirstName,
    String? workerLastName,
    String? workerMobile,
    String? workerType,
    required String partnerId,
    String? partnerBusinessName,
    String? partnerMobile,
    String? invitationId,
    @Default('ACTIVE') String affiliationStatus,
    String? consentGivenAt,
    required String affiliatedAt,
    String? terminatedAt,
    String? terminationReason,
  }) = _WorkerAffiliationModel;

  factory WorkerAffiliationModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerAffiliationModelFromJson(json);
}

@freezed
class WorkerAvailabilityModel with _$WorkerAvailabilityModel {
  const factory WorkerAvailabilityModel({
    required String id,
    required String workerId,
    @Default(false) bool isOnline,
    @Default(false) bool isBusy,
    @JsonKey(fromJson: _toNullableDouble) double? currentLatitude,
    @JsonKey(fromJson: _toNullableDouble) double? currentLongitude,
    required String lastHeartbeatAt,
    @Default(false) bool isStale,
    required String updatedAt,
  }) = _WorkerAvailabilityModel;

  factory WorkerAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerAvailabilityModelFromJson(json);
}

// ============================================================================
// Admin Governance Models
// ============================================================================

@freezed
class VerificationQueueSummary with _$VerificationQueueSummary {
  const factory VerificationQueueSummary({
    @Default(0) int pendingPartners,
    @Default(0) int pendingVehicles,
    @Default(0) int pendingDrivers,
    @Default(0) int pendingWorkers,
    @Default(0) int totalPending,
  }) = _VerificationQueueSummary;

  factory VerificationQueueSummary.fromJson(Map<String, dynamic> json) =>
      _$VerificationQueueSummaryFromJson(json);
}

@freezed
class KycDocumentTypeModel with _$KycDocumentTypeModel {
  const factory KycDocumentTypeModel({
    required String id,
    required String typeCode,
    required String typeName,
    String? description,
    @Default(false) bool requiresExpiryDate,
    @Default(true) bool isActive,
  }) = _KycDocumentTypeModel;

  factory KycDocumentTypeModel.fromJson(Map<String, dynamic> json) =>
      _$KycDocumentTypeModelFromJson(json);
}

@freezed
class KycRequirementRuleModel with _$KycRequirementRuleModel {
  const factory KycRequirementRuleModel({
    required String id,
    required String roleName,
    required String profileType,
    required String documentTypeId,
    required String documentTypeCode,
    required String documentTypeName,
    @Default(true) bool isMandatory,
    int? validityDays,
    @Default(true) bool isActive,
  }) = _KycRequirementRuleModel;

  factory KycRequirementRuleModel.fromJson(Map<String, dynamic> json) =>
      _$KycRequirementRuleModelFromJson(json);
}

@freezed
class PermissionModel with _$PermissionModel {
  const factory PermissionModel({
    required String id,
    required String permissionCode,
    String? description,
  }) = _PermissionModel;

  factory PermissionModel.fromJson(Map<String, dynamic> json) =>
      _$PermissionModelFromJson(json);
}
