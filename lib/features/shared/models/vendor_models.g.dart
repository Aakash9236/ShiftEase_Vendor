// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartnerAvailabilityInfoImpl _$$PartnerAvailabilityInfoImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerAvailabilityInfoImpl(
  isOnline: json['isOnline'] as bool? ?? false,
  isBusy: json['isBusy'] as bool? ?? false,
  currentBookingId: json['currentBookingId'] as String?,
  lastHeartbeatAt: json['lastHeartbeatAt'] as String?,
);

Map<String, dynamic> _$$PartnerAvailabilityInfoImplToJson(
  _$PartnerAvailabilityInfoImpl instance,
) => <String, dynamic>{
  'isOnline': instance.isOnline,
  'isBusy': instance.isBusy,
  'currentBookingId': instance.currentBookingId,
  'lastHeartbeatAt': instance.lastHeartbeatAt,
};

_$PartnerProfileModelImpl _$$PartnerProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerProfileModelImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  profileType: json['profileType'] as String? ?? 'INDIVIDUAL',
  legalName: json['legalName'] as String,
  businessName: json['businessName'] as String?,
  businessDescription: json['businessDescription'] as String?,
  experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
  approvalStatus: json['approvalStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  reviewedBy: json['reviewedBy'] as String?,
  reviewedAt: json['reviewedAt'] as String?,
  documentsCount: (json['documentsCount'] as num?)?.toInt() ?? 0,
  skillsCount: (json['skillsCount'] as num?)?.toInt() ?? 0,
  serviceAreasCount: (json['serviceAreasCount'] as num?)?.toInt() ?? 0,
  availability: json['availability'] == null
      ? null
      : PartnerAvailabilityInfo.fromJson(
          json['availability'] as Map<String, dynamic>,
        ),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$$PartnerProfileModelImplToJson(
  _$PartnerProfileModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'profileType': instance.profileType,
  'legalName': instance.legalName,
  'businessName': instance.businessName,
  'businessDescription': instance.businessDescription,
  'experienceYears': instance.experienceYears,
  'approvalStatus': instance.approvalStatus,
  'rejectionReason': instance.rejectionReason,
  'reviewedBy': instance.reviewedBy,
  'reviewedAt': instance.reviewedAt,
  'documentsCount': instance.documentsCount,
  'skillsCount': instance.skillsCount,
  'serviceAreasCount': instance.serviceAreasCount,
  'availability': instance.availability,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

_$PartnerDocumentModelImpl _$$PartnerDocumentModelImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerDocumentModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String?,
  documentType: json['documentType'] as String,
  documentStorageKey: json['documentStorageKey'] as String?,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  reviewedBy: json['reviewedBy'] as String?,
  reviewedAt: json['reviewedAt'] as String?,
  uploadedAt: json['uploadedAt'] as String,
);

Map<String, dynamic> _$$PartnerDocumentModelImplToJson(
  _$PartnerDocumentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'documentType': instance.documentType,
  'documentStorageKey': instance.documentStorageKey,
  'verificationStatus': instance.verificationStatus,
  'rejectionReason': instance.rejectionReason,
  'reviewedBy': instance.reviewedBy,
  'reviewedAt': instance.reviewedAt,
  'uploadedAt': instance.uploadedAt,
};

_$PartnerSkillModelImpl _$$PartnerSkillModelImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerSkillModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String?,
  serviceCategoryId: json['serviceCategoryId'] as String,
  categoryName: json['categoryName'] as String?,
  categoryCode: json['categoryCode'] as String?,
  experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  isActive: json['isActive'] as bool? ?? true,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$$PartnerSkillModelImplToJson(
  _$PartnerSkillModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'serviceCategoryId': instance.serviceCategoryId,
  'categoryName': instance.categoryName,
  'categoryCode': instance.categoryCode,
  'experienceYears': instance.experienceYears,
  'verificationStatus': instance.verificationStatus,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
};

_$PartnerServiceAreaModelImpl _$$PartnerServiceAreaModelImplFromJson(
  Map<String, dynamic> json,
) => _$PartnerServiceAreaModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String?,
  cityId: json['cityId'] as String,
  cityName: json['cityName'] as String?,
  areaId: json['areaId'] as String?,
  areaName: json['areaName'] as String?,
  coverageType: json['coverageType'] as String? ?? 'CITY',
  serviceRadiusKm: _toNullableDouble(json['serviceRadiusKm']),
  isActive: json['isActive'] as bool? ?? true,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$$PartnerServiceAreaModelImplToJson(
  _$PartnerServiceAreaModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'cityId': instance.cityId,
  'cityName': instance.cityName,
  'areaId': instance.areaId,
  'areaName': instance.areaName,
  'coverageType': instance.coverageType,
  'serviceRadiusKm': instance.serviceRadiusKm,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
};

_$VehicleOwnershipInfoImpl _$$VehicleOwnershipInfoImplFromJson(
  Map<String, dynamic> json,
) => _$VehicleOwnershipInfoImpl(
  ownershipType: json['ownershipType'] as String,
  ownerName: json['ownerName'] as String?,
  ownershipStatus: json['ownershipStatus'] as String? ?? 'ACTIVE',
  isPrimary: json['isPrimary'] as bool? ?? false,
  assignedAt: json['assignedAt'] as String?,
  unassignedAt: json['unassignedAt'] as String?,
);

Map<String, dynamic> _$$VehicleOwnershipInfoImplToJson(
  _$VehicleOwnershipInfoImpl instance,
) => <String, dynamic>{
  'ownershipType': instance.ownershipType,
  'ownerName': instance.ownerName,
  'ownershipStatus': instance.ownershipStatus,
  'isPrimary': instance.isPrimary,
  'assignedAt': instance.assignedAt,
  'unassignedAt': instance.unassignedAt,
};

_$VehicleEligibilityInfoImpl _$$VehicleEligibilityInfoImplFromJson(
  Map<String, dynamic> json,
) => _$VehicleEligibilityInfoImpl(
  isOperational: json['isOperational'] as bool? ?? false,
  canAcceptBookings: json['canAcceptBookings'] as bool? ?? false,
  reasons:
      (json['reasons'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$VehicleEligibilityInfoImplToJson(
  _$VehicleEligibilityInfoImpl instance,
) => <String, dynamic>{
  'isOperational': instance.isOperational,
  'canAcceptBookings': instance.canAcceptBookings,
  'reasons': instance.reasons,
};

_$VehicleDocumentModelImpl _$$VehicleDocumentModelImplFromJson(
  Map<String, dynamic> json,
) => _$VehicleDocumentModelImpl(
  id: json['id'] as String,
  vehicleId: json['vehicleId'] as String,
  documentType: json['documentType'] as String,
  documentStorageKey: json['documentStorageKey'] as String?,
  expiryDate: json['expiryDate'] as String?,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  reviewedBy: json['reviewedBy'] as String?,
  reviewedAt: json['reviewedAt'] as String?,
  uploadedAt: json['uploadedAt'] as String,
  isExpired: json['isExpired'] as bool? ?? false,
  isExpiringSoon: json['isExpiringSoon'] as bool? ?? false,
  daysRemaining: (json['daysRemaining'] as num?)?.toInt() ?? -1,
);

Map<String, dynamic> _$$VehicleDocumentModelImplToJson(
  _$VehicleDocumentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'vehicleId': instance.vehicleId,
  'documentType': instance.documentType,
  'documentStorageKey': instance.documentStorageKey,
  'expiryDate': instance.expiryDate,
  'verificationStatus': instance.verificationStatus,
  'rejectionReason': instance.rejectionReason,
  'reviewedBy': instance.reviewedBy,
  'reviewedAt': instance.reviewedAt,
  'uploadedAt': instance.uploadedAt,
  'isExpired': instance.isExpired,
  'isExpiringSoon': instance.isExpiringSoon,
  'daysRemaining': instance.daysRemaining,
};

_$VehicleModelImpl _$$VehicleModelImplFromJson(
  Map<String, dynamic> json,
) => _$VehicleModelImpl(
  id: json['id'] as String,
  vehicleTypeId: json['vehicleTypeId'] as String?,
  vehicleType: json['vehicleType'] == null
      ? null
      : VehicleTypeModel.fromJson(json['vehicleType'] as Map<String, dynamic>),
  registrationNumber: json['registrationNumber'] as String,
  make: json['make'] as String?,
  model: json['model'] as String?,
  manufacturingYear: (json['manufacturingYear'] as num?)?.toInt(),
  rcNumber: json['rcNumber'] as String?,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  isActive: json['isActive'] as bool? ?? true,
  isPrimary: json['isPrimary'] as bool? ?? false,
  operationalStatus: json['operationalStatus'] as bool? ?? false,
  hasExpiredDocuments: json['hasExpiredDocuments'] as bool? ?? false,
  ownership: json['ownership'] == null
      ? null
      : VehicleOwnershipInfo.fromJson(
          json['ownership'] as Map<String, dynamic>,
        ),
  operationalEligibility: json['operationalEligibility'] == null
      ? null
      : VehicleEligibilityInfo.fromJson(
          json['operationalEligibility'] as Map<String, dynamic>,
        ),
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => VehicleDocumentModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VehicleDocumentModel>[],
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$$VehicleModelImplToJson(_$VehicleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicleTypeId': instance.vehicleTypeId,
      'vehicleType': instance.vehicleType,
      'registrationNumber': instance.registrationNumber,
      'make': instance.make,
      'model': instance.model,
      'manufacturingYear': instance.manufacturingYear,
      'rcNumber': instance.rcNumber,
      'verificationStatus': instance.verificationStatus,
      'rejectionReason': instance.rejectionReason,
      'isActive': instance.isActive,
      'isPrimary': instance.isPrimary,
      'operationalStatus': instance.operationalStatus,
      'hasExpiredDocuments': instance.hasExpiredDocuments,
      'ownership': instance.ownership,
      'operationalEligibility': instance.operationalEligibility,
      'documents': instance.documents,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

_$DriverKycComplianceImpl _$$DriverKycComplianceImplFromJson(
  Map<String, dynamic> json,
) => _$DriverKycComplianceImpl(
  isValid: json['isValid'] as bool? ?? false,
  missingTypes:
      (json['missingTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  unverifiedTypes:
      (json['unverifiedTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  expiredTypes:
      (json['expiredTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  expiringSoonTypes:
      (json['expiringSoonTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  incompatibleLicenceClasses:
      (json['incompatibleLicenceClasses'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  reasons:
      (json['reasons'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$DriverKycComplianceImplToJson(
  _$DriverKycComplianceImpl instance,
) => <String, dynamic>{
  'isValid': instance.isValid,
  'missingTypes': instance.missingTypes,
  'unverifiedTypes': instance.unverifiedTypes,
  'expiredTypes': instance.expiredTypes,
  'expiringSoonTypes': instance.expiringSoonTypes,
  'incompatibleLicenceClasses': instance.incompatibleLicenceClasses,
  'reasons': instance.reasons,
};

_$DriverProfileModelImpl _$$DriverProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$DriverProfileModelImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  gender: json['gender'] as String?,
  profileImageUrl: json['profileImageUrl'] as String?,
  bio: json['bio'] as String?,
  experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
  licenceNumber: json['licenceNumber'] as String?,
  licenceClasses:
      (json['licenceClasses'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  licenceExpiryDate: json['licenceExpiryDate'] as String?,
  issuingAuthority: json['issuingAuthority'] as String?,
  submissionStatus: json['submissionStatus'] as String? ?? 'DRAFT',
  approvalStatus: json['approvalStatus'] as String? ?? 'PENDING',
  isSuspended: json['isSuspended'] as bool? ?? false,
  rejectionReason: json['rejectionReason'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  roles:
      (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  kycCompliance: json['kycCompliance'] == null
      ? null
      : DriverKycCompliance.fromJson(
          json['kycCompliance'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$DriverProfileModelImplToJson(
  _$DriverProfileModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'dateOfBirth': instance.dateOfBirth,
  'gender': instance.gender,
  'profileImageUrl': instance.profileImageUrl,
  'bio': instance.bio,
  'experienceYears': instance.experienceYears,
  'licenceNumber': instance.licenceNumber,
  'licenceClasses': instance.licenceClasses,
  'licenceExpiryDate': instance.licenceExpiryDate,
  'issuingAuthority': instance.issuingAuthority,
  'submissionStatus': instance.submissionStatus,
  'approvalStatus': instance.approvalStatus,
  'isSuspended': instance.isSuspended,
  'rejectionReason': instance.rejectionReason,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'roles': instance.roles,
  'kycCompliance': instance.kycCompliance,
};

_$DriverDocumentModelImpl _$$DriverDocumentModelImplFromJson(
  Map<String, dynamic> json,
) => _$DriverDocumentModelImpl(
  id: json['id'] as String,
  driverId: json['driverId'] as String?,
  documentType: json['documentType'] as String,
  documentNumber: json['documentNumber'] as String?,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  expiryDate: json['expiryDate'] as String?,
  uploadedAt: json['uploadedAt'] as String,
  isLatest: json['isLatest'] as bool? ?? true,
  isExpired: json['isExpired'] as bool? ?? false,
  isExpiringSoon: json['isExpiringSoon'] as bool? ?? false,
  daysRemaining: (json['daysRemaining'] as num?)?.toInt() ?? -1,
  hasFile: json['hasFile'] as bool? ?? true,
);

Map<String, dynamic> _$$DriverDocumentModelImplToJson(
  _$DriverDocumentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'driverId': instance.driverId,
  'documentType': instance.documentType,
  'documentNumber': instance.documentNumber,
  'verificationStatus': instance.verificationStatus,
  'rejectionReason': instance.rejectionReason,
  'expiryDate': instance.expiryDate,
  'uploadedAt': instance.uploadedAt,
  'isLatest': instance.isLatest,
  'isExpired': instance.isExpired,
  'isExpiringSoon': instance.isExpiringSoon,
  'daysRemaining': instance.daysRemaining,
  'hasFile': instance.hasFile,
};

_$DriverInvitationModelImpl _$$DriverInvitationModelImplFromJson(
  Map<String, dynamic> json,
) => _$DriverInvitationModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String,
  partnerName: json['partnerName'] as String?,
  partnerBusinessName: json['partnerBusinessName'] as String?,
  invitedMobile: json['invitedMobile'] as String,
  driverName: json['driverName'] as String?,
  driverUserId: json['driverUserId'] as String?,
  invitationStatus: json['invitationStatus'] as String? ?? 'PENDING',
  notes: json['notes'] as String?,
  expiresAt: json['expiresAt'] as String,
  respondedAt: json['respondedAt'] as String?,
  rejectionReason: json['rejectionReason'] as String?,
  revokedAt: json['revokedAt'] as String?,
  createdAt: json['createdAt'] as String?,
  isExpired: json['isExpired'] as bool? ?? false,
  invitationToken: json['invitationToken'] as String?,
);

Map<String, dynamic> _$$DriverInvitationModelImplToJson(
  _$DriverInvitationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'partnerName': instance.partnerName,
  'partnerBusinessName': instance.partnerBusinessName,
  'invitedMobile': instance.invitedMobile,
  'driverName': instance.driverName,
  'driverUserId': instance.driverUserId,
  'invitationStatus': instance.invitationStatus,
  'notes': instance.notes,
  'expiresAt': instance.expiresAt,
  'respondedAt': instance.respondedAt,
  'rejectionReason': instance.rejectionReason,
  'revokedAt': instance.revokedAt,
  'createdAt': instance.createdAt,
  'isExpired': instance.isExpired,
  'invitationToken': instance.invitationToken,
};

_$DriverAffiliationModelImpl _$$DriverAffiliationModelImplFromJson(
  Map<String, dynamic> json,
) => _$DriverAffiliationModelImpl(
  id: json['id'] as String,
  driverId: json['driverId'] as String,
  driverName: json['driverName'] as String?,
  driverMobile: json['driverMobile'] as String?,
  partnerId: json['partnerId'] as String,
  partnerBusinessName: json['partnerBusinessName'] as String?,
  partnerMobile: json['partnerMobile'] as String?,
  invitationId: json['invitationId'] as String?,
  affiliationStatus: json['affiliationStatus'] as String? ?? 'ACTIVE',
  affiliatedAt: json['affiliatedAt'] as String,
  terminatedAt: json['terminatedAt'] as String?,
  terminationReason: json['terminationReason'] as String?,
);

Map<String, dynamic> _$$DriverAffiliationModelImplToJson(
  _$DriverAffiliationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'driverId': instance.driverId,
  'driverName': instance.driverName,
  'driverMobile': instance.driverMobile,
  'partnerId': instance.partnerId,
  'partnerBusinessName': instance.partnerBusinessName,
  'partnerMobile': instance.partnerMobile,
  'invitationId': instance.invitationId,
  'affiliationStatus': instance.affiliationStatus,
  'affiliatedAt': instance.affiliatedAt,
  'terminatedAt': instance.terminatedAt,
  'terminationReason': instance.terminationReason,
};

_$DriverAssignmentModelImpl _$$DriverAssignmentModelImplFromJson(
  Map<String, dynamic> json,
) => _$DriverAssignmentModelImpl(
  id: json['id'] as String,
  driverId: json['driverId'] as String,
  driverName: json['driverName'] as String?,
  driverMobile: json['driverMobile'] as String?,
  vehicleId: json['vehicleId'] as String,
  registrationNumber: json['registrationNumber'] as String?,
  vehicleTypeCode: json['vehicleTypeCode'] as String?,
  partnerId: json['partnerId'] as String,
  partnerBusinessName: json['partnerBusinessName'] as String?,
  assignmentStatus: json['assignmentStatus'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String?,
  actualStartTime: json['actualStartTime'] as String?,
  actualEndTime: json['actualEndTime'] as String?,
  notes: json['notes'] as String?,
  cancellationReason: json['cancellationReason'] as String?,
  cancelledBy: json['cancelledBy'] as String?,
  cancelledAt: json['cancelledAt'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$$DriverAssignmentModelImplToJson(
  _$DriverAssignmentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'driverId': instance.driverId,
  'driverName': instance.driverName,
  'driverMobile': instance.driverMobile,
  'vehicleId': instance.vehicleId,
  'registrationNumber': instance.registrationNumber,
  'vehicleTypeCode': instance.vehicleTypeCode,
  'partnerId': instance.partnerId,
  'partnerBusinessName': instance.partnerBusinessName,
  'assignmentStatus': instance.assignmentStatus,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'actualStartTime': instance.actualStartTime,
  'actualEndTime': instance.actualEndTime,
  'notes': instance.notes,
  'cancellationReason': instance.cancellationReason,
  'cancelledBy': instance.cancelledBy,
  'cancelledAt': instance.cancelledAt,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

_$DriverAvailabilityModelImpl _$$DriverAvailabilityModelImplFromJson(
  Map<String, dynamic> json,
) => _$DriverAvailabilityModelImpl(
  driverId: json['driverId'] as String,
  isOnline: json['isOnline'] as bool? ?? false,
  isBusy: json['isBusy'] as bool? ?? false,
  currentAssignmentId: json['currentAssignmentId'] as String?,
  lastHeartbeatAt: json['lastHeartbeatAt'] as String,
);

Map<String, dynamic> _$$DriverAvailabilityModelImplToJson(
  _$DriverAvailabilityModelImpl instance,
) => <String, dynamic>{
  'driverId': instance.driverId,
  'isOnline': instance.isOnline,
  'isBusy': instance.isBusy,
  'currentAssignmentId': instance.currentAssignmentId,
  'lastHeartbeatAt': instance.lastHeartbeatAt,
};

_$WorkerKycComplianceImpl _$$WorkerKycComplianceImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerKycComplianceImpl(
  isValid: json['isValid'] as bool? ?? false,
  missingDocuments:
      (json['missingDocuments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  unverifiedDocuments:
      (json['unverifiedDocuments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  expiredDocuments:
      (json['expiredDocuments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  expiringSoonDocuments:
      (json['expiringSoonDocuments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  missingSkills:
      (json['missingSkills'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  unverifiedSkills:
      (json['unverifiedSkills'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  reasons:
      (json['reasons'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$WorkerKycComplianceImplToJson(
  _$WorkerKycComplianceImpl instance,
) => <String, dynamic>{
  'isValid': instance.isValid,
  'missingDocuments': instance.missingDocuments,
  'unverifiedDocuments': instance.unverifiedDocuments,
  'expiredDocuments': instance.expiredDocuments,
  'expiringSoonDocuments': instance.expiringSoonDocuments,
  'missingSkills': instance.missingSkills,
  'unverifiedSkills': instance.unverifiedSkills,
  'reasons': instance.reasons,
};

_$WorkerProfileModelImpl _$$WorkerProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerProfileModelImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  gender: json['gender'] as String?,
  profileImageUrl: json['profileImageUrl'] as String?,
  bio: json['bio'] as String?,
  workerType: json['workerType'] as String? ?? 'HELPER',
  experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
  primaryCityId: json['primaryCityId'] as String?,
  primaryCityName: json['primaryCityName'] as String?,
  submissionStatus: json['submissionStatus'] as String? ?? 'DRAFT',
  approvalStatus: json['approvalStatus'] as String? ?? 'PENDING',
  isSuspended: json['isSuspended'] as bool? ?? false,
  rejectionReason: json['rejectionReason'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  roles:
      (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  kycCompliance: json['kycCompliance'] == null
      ? null
      : WorkerKycCompliance.fromJson(
          json['kycCompliance'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$WorkerProfileModelImplToJson(
  _$WorkerProfileModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'dateOfBirth': instance.dateOfBirth,
  'gender': instance.gender,
  'profileImageUrl': instance.profileImageUrl,
  'bio': instance.bio,
  'workerType': instance.workerType,
  'experienceYears': instance.experienceYears,
  'primaryCityId': instance.primaryCityId,
  'primaryCityName': instance.primaryCityName,
  'submissionStatus': instance.submissionStatus,
  'approvalStatus': instance.approvalStatus,
  'isSuspended': instance.isSuspended,
  'rejectionReason': instance.rejectionReason,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'roles': instance.roles,
  'kycCompliance': instance.kycCompliance,
};

_$WorkerStatusSummaryImpl _$$WorkerStatusSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerStatusSummaryImpl(
  workerId: json['workerId'] as String,
  submissionStatus: json['submissionStatus'] as String,
  approvalStatus: json['approvalStatus'] as String,
  workerType: json['workerType'] as String,
  isSuspended: json['isSuspended'] as bool? ?? false,
  rejectionReason: json['rejectionReason'] as String?,
  isReadyForSubmission: json['isReadyForSubmission'] as bool? ?? false,
  kycCompliance: json['kycCompliance'] == null
      ? null
      : WorkerKycCompliance.fromJson(
          json['kycCompliance'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$WorkerStatusSummaryImplToJson(
  _$WorkerStatusSummaryImpl instance,
) => <String, dynamic>{
  'workerId': instance.workerId,
  'submissionStatus': instance.submissionStatus,
  'approvalStatus': instance.approvalStatus,
  'workerType': instance.workerType,
  'isSuspended': instance.isSuspended,
  'rejectionReason': instance.rejectionReason,
  'isReadyForSubmission': instance.isReadyForSubmission,
  'kycCompliance': instance.kycCompliance,
};

_$WorkerDocumentModelImpl _$$WorkerDocumentModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerDocumentModelImpl(
  id: json['id'] as String,
  workerId: json['workerId'] as String?,
  documentType: json['documentType'] as String,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  expiryDate: json['expiryDate'] as String?,
  uploadedAt: json['uploadedAt'] as String,
  isLatest: json['isLatest'] as bool? ?? true,
  isExpired: json['isExpired'] as bool? ?? false,
  isExpiringSoon: json['isExpiringSoon'] as bool? ?? false,
  daysRemaining: (json['daysRemaining'] as num?)?.toInt() ?? -1,
  hasFile: json['hasFile'] as bool? ?? true,
);

Map<String, dynamic> _$$WorkerDocumentModelImplToJson(
  _$WorkerDocumentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'workerId': instance.workerId,
  'documentType': instance.documentType,
  'verificationStatus': instance.verificationStatus,
  'rejectionReason': instance.rejectionReason,
  'expiryDate': instance.expiryDate,
  'uploadedAt': instance.uploadedAt,
  'isLatest': instance.isLatest,
  'isExpired': instance.isExpired,
  'isExpiringSoon': instance.isExpiringSoon,
  'daysRemaining': instance.daysRemaining,
  'hasFile': instance.hasFile,
};

_$WorkerSkillModelImpl _$$WorkerSkillModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerSkillModelImpl(
  id: json['id'] as String,
  workerId: json['workerId'] as String?,
  serviceCategoryId: json['serviceCategoryId'] as String,
  serviceCategoryName: json['serviceCategoryName'] as String?,
  serviceCategoryCode: json['serviceCategoryCode'] as String?,
  categoryName: json['categoryName'] as String?,
  categoryCode: json['categoryCode'] as String?,
  experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
  verificationStatus: json['verificationStatus'] as String? ?? 'PENDING',
  rejectionReason: json['rejectionReason'] as String?,
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$$WorkerSkillModelImplToJson(
  _$WorkerSkillModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'workerId': instance.workerId,
  'serviceCategoryId': instance.serviceCategoryId,
  'serviceCategoryName': instance.serviceCategoryName,
  'serviceCategoryCode': instance.serviceCategoryCode,
  'categoryName': instance.categoryName,
  'categoryCode': instance.categoryCode,
  'experienceYears': instance.experienceYears,
  'verificationStatus': instance.verificationStatus,
  'rejectionReason': instance.rejectionReason,
  'isActive': instance.isActive,
};

_$WorkerInvitationModelImpl _$$WorkerInvitationModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerInvitationModelImpl(
  id: json['id'] as String,
  partnerId: json['partnerId'] as String,
  partnerBusinessName: json['partnerBusinessName'] as String?,
  invitedMobile: json['invitedMobile'] as String,
  workerName: json['workerName'] as String?,
  workerUserId: json['workerUserId'] as String?,
  invitationStatus: json['invitationStatus'] as String? ?? 'PENDING',
  proposedRole: json['proposedRole'] as String?,
  notes: json['notes'] as String?,
  expiresAt: json['expiresAt'] as String,
  respondedAt: json['respondedAt'] as String?,
  rejectionReason: json['rejectionReason'] as String?,
  revokedAt: json['revokedAt'] as String?,
  resendCount: (json['resendCount'] as num?)?.toInt() ?? 0,
  createdAt: json['createdAt'] as String?,
  isExpired: json['isExpired'] as bool? ?? false,
  invitationToken: json['invitationToken'] as String?,
);

Map<String, dynamic> _$$WorkerInvitationModelImplToJson(
  _$WorkerInvitationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'partnerId': instance.partnerId,
  'partnerBusinessName': instance.partnerBusinessName,
  'invitedMobile': instance.invitedMobile,
  'workerName': instance.workerName,
  'workerUserId': instance.workerUserId,
  'invitationStatus': instance.invitationStatus,
  'proposedRole': instance.proposedRole,
  'notes': instance.notes,
  'expiresAt': instance.expiresAt,
  'respondedAt': instance.respondedAt,
  'rejectionReason': instance.rejectionReason,
  'revokedAt': instance.revokedAt,
  'resendCount': instance.resendCount,
  'createdAt': instance.createdAt,
  'isExpired': instance.isExpired,
  'invitationToken': instance.invitationToken,
};

_$WorkerAffiliationModelImpl _$$WorkerAffiliationModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerAffiliationModelImpl(
  id: json['id'] as String,
  workerId: json['workerId'] as String?,
  workerFirstName: json['workerFirstName'] as String?,
  workerLastName: json['workerLastName'] as String?,
  workerMobile: json['workerMobile'] as String?,
  workerType: json['workerType'] as String?,
  partnerId: json['partnerId'] as String,
  partnerBusinessName: json['partnerBusinessName'] as String?,
  partnerMobile: json['partnerMobile'] as String?,
  invitationId: json['invitationId'] as String?,
  affiliationStatus: json['affiliationStatus'] as String? ?? 'ACTIVE',
  consentGivenAt: json['consentGivenAt'] as String?,
  affiliatedAt: json['affiliatedAt'] as String,
  terminatedAt: json['terminatedAt'] as String?,
  terminationReason: json['terminationReason'] as String?,
);

Map<String, dynamic> _$$WorkerAffiliationModelImplToJson(
  _$WorkerAffiliationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'workerId': instance.workerId,
  'workerFirstName': instance.workerFirstName,
  'workerLastName': instance.workerLastName,
  'workerMobile': instance.workerMobile,
  'workerType': instance.workerType,
  'partnerId': instance.partnerId,
  'partnerBusinessName': instance.partnerBusinessName,
  'partnerMobile': instance.partnerMobile,
  'invitationId': instance.invitationId,
  'affiliationStatus': instance.affiliationStatus,
  'consentGivenAt': instance.consentGivenAt,
  'affiliatedAt': instance.affiliatedAt,
  'terminatedAt': instance.terminatedAt,
  'terminationReason': instance.terminationReason,
};

_$WorkerAvailabilityModelImpl _$$WorkerAvailabilityModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkerAvailabilityModelImpl(
  id: json['id'] as String,
  workerId: json['workerId'] as String,
  isOnline: json['isOnline'] as bool? ?? false,
  isBusy: json['isBusy'] as bool? ?? false,
  currentLatitude: _toNullableDouble(json['currentLatitude']),
  currentLongitude: _toNullableDouble(json['currentLongitude']),
  lastHeartbeatAt: json['lastHeartbeatAt'] as String,
  isStale: json['isStale'] as bool? ?? false,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$$WorkerAvailabilityModelImplToJson(
  _$WorkerAvailabilityModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'workerId': instance.workerId,
  'isOnline': instance.isOnline,
  'isBusy': instance.isBusy,
  'currentLatitude': instance.currentLatitude,
  'currentLongitude': instance.currentLongitude,
  'lastHeartbeatAt': instance.lastHeartbeatAt,
  'isStale': instance.isStale,
  'updatedAt': instance.updatedAt,
};

_$VerificationQueueSummaryImpl _$$VerificationQueueSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$VerificationQueueSummaryImpl(
  pendingPartners: (json['pendingPartners'] as num?)?.toInt() ?? 0,
  pendingVehicles: (json['pendingVehicles'] as num?)?.toInt() ?? 0,
  pendingDrivers: (json['pendingDrivers'] as num?)?.toInt() ?? 0,
  pendingWorkers: (json['pendingWorkers'] as num?)?.toInt() ?? 0,
  totalPending: (json['totalPending'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$VerificationQueueSummaryImplToJson(
  _$VerificationQueueSummaryImpl instance,
) => <String, dynamic>{
  'pendingPartners': instance.pendingPartners,
  'pendingVehicles': instance.pendingVehicles,
  'pendingDrivers': instance.pendingDrivers,
  'pendingWorkers': instance.pendingWorkers,
  'totalPending': instance.totalPending,
};

_$KycDocumentTypeModelImpl _$$KycDocumentTypeModelImplFromJson(
  Map<String, dynamic> json,
) => _$KycDocumentTypeModelImpl(
  id: json['id'] as String,
  typeCode: json['typeCode'] as String,
  typeName: json['typeName'] as String,
  description: json['description'] as String?,
  requiresExpiryDate: json['requiresExpiryDate'] as bool? ?? false,
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$$KycDocumentTypeModelImplToJson(
  _$KycDocumentTypeModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'typeCode': instance.typeCode,
  'typeName': instance.typeName,
  'description': instance.description,
  'requiresExpiryDate': instance.requiresExpiryDate,
  'isActive': instance.isActive,
};

_$KycRequirementRuleModelImpl _$$KycRequirementRuleModelImplFromJson(
  Map<String, dynamic> json,
) => _$KycRequirementRuleModelImpl(
  id: json['id'] as String,
  roleName: json['roleName'] as String,
  profileType: json['profileType'] as String,
  documentTypeId: json['documentTypeId'] as String,
  documentTypeCode: json['documentTypeCode'] as String,
  documentTypeName: json['documentTypeName'] as String,
  isMandatory: json['isMandatory'] as bool? ?? true,
  validityDays: (json['validityDays'] as num?)?.toInt(),
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$$KycRequirementRuleModelImplToJson(
  _$KycRequirementRuleModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'roleName': instance.roleName,
  'profileType': instance.profileType,
  'documentTypeId': instance.documentTypeId,
  'documentTypeCode': instance.documentTypeCode,
  'documentTypeName': instance.documentTypeName,
  'isMandatory': instance.isMandatory,
  'validityDays': instance.validityDays,
  'isActive': instance.isActive,
};

_$PermissionModelImpl _$$PermissionModelImplFromJson(
  Map<String, dynamic> json,
) => _$PermissionModelImpl(
  id: json['id'] as String,
  permissionCode: json['permissionCode'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$$PermissionModelImplToJson(
  _$PermissionModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'permissionCode': instance.permissionCode,
  'description': instance.description,
};
