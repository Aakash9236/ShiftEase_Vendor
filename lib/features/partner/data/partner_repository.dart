import 'package:vendor_app/core/core.dart';
import 'package:dio/dio.dart';

import '../../shared/models/vendor_models.dart';

class PartnerRepository {
  PartnerRepository(this._client);

  final ApiClient _client;

  Future<PartnerProfileModel> onboardPartner({
    required String profileType,
    required String legalName,
    String? businessName,
    String? businessDescription,
    int experienceYears = 0,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerOnboarding,
      data: {
        'profileType': profileType,
        'legalName': legalName.trim(),
        if (businessName != null && businessName.trim().isNotEmpty)
          'businessName': businessName.trim(),
        if (businessDescription != null && businessDescription.trim().isNotEmpty)
          'businessDescription': businessDescription.trim(),
        'experienceYears': experienceYears,
      },
      parser: (raw) => PartnerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<PartnerProfileModel> getProfile() async {
    final env = await _client.get(
      ApiPaths.partnerProfile,
      parser: (raw) => PartnerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<PartnerProfileModel> updateProfile({
    String? legalName,
    String? businessName,
    String? businessDescription,
    int? experienceYears,
  }) async {
    final env = await _client.patch(
      ApiPaths.partnerProfile,
      data: {
        if (legalName != null && legalName.trim().isNotEmpty) 'legalName': legalName.trim(),
        if (businessName != null) 'businessName': businessName.trim(),
        if (businessDescription != null) 'businessDescription': businessDescription.trim(),
        'experienceYears': ?experienceYears,
      },
      parser: (raw) => PartnerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<PartnerDocumentModel>> getDocuments() async {
    final env = await _client.get(
      ApiPaths.partnerDocuments,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => PartnerDocumentModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<PartnerDocumentModel> uploadDocument({
    required String documentType,
    required MultipartFile file,
  }) async {
    final formData = FormData.fromMap({
      'documentType': documentType.trim().toUpperCase(),
      'file': file,
    });
    final env = await _client.uploadMultipart(
      ApiPaths.partnerDocuments,
      formData: formData,
      parser: (raw) => PartnerDocumentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<PartnerSkillModel>> getSkills() async {
    final env = await _client.get(
      ApiPaths.partnerSkills,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => PartnerSkillModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<PartnerSkillModel> addSkill({
    required String serviceCategoryId,
    int experienceYears = 0,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerSkills,
      data: {
        'serviceCategoryId': serviceCategoryId,
        'experienceYears': experienceYears,
      },
      parser: (raw) => PartnerSkillModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<PartnerServiceAreaModel>> getServiceAreas() async {
    final env = await _client.get(
      ApiPaths.partnerServiceAreas,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => PartnerServiceAreaModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<PartnerServiceAreaModel> addServiceArea({
    required String cityId,
    String? areaId,
    String coverageType = 'CITY',
    double? serviceRadiusKm,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerServiceAreas,
      data: {
        'cityId': cityId,
        'coverageType': coverageType,
        if (coverageType == 'AREA' && areaId != null) 'areaId': areaId,
        'serviceRadiusKm': ?serviceRadiusKm,
      },
      parser: (raw) => PartnerServiceAreaModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  // ---- Vehicles Fleet ----
  Future<List<VehicleTypeModel>> getVehicleTypes() async {
    final env = await _client.get(
      ApiPaths.vehicleTypesPublic,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => VehicleTypeModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<VehicleModel>> listVehicles() async {
    final env = await _client.get(
      ApiPaths.partnerVehicles,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => VehicleModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<VehicleModel> registerVehicle({
    required String vehicleTypeId,
    required String registrationNumber,
    required String ownershipType,
    String? ownerName,
    String? make,
    String? model,
    int? manufacturingYear,
    String? rcNumber,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerVehicles,
      data: {
        'vehicleTypeId': vehicleTypeId,
        'registrationNumber': registrationNumber.trim(),
        'ownershipType': ownershipType,
        if (ownerName != null && ownerName.trim().isNotEmpty) 'ownerName': ownerName.trim(),
        if (make != null && make.trim().isNotEmpty) 'make': make.trim(),
        if (model != null && model.trim().isNotEmpty) 'model': model.trim(),
        'manufacturingYear': ?manufacturingYear,
        if (rcNumber != null && rcNumber.trim().isNotEmpty) 'rcNumber': rcNumber.trim(),
      },
      parser: (raw) => VehicleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<VehicleModel> getVehicleById(String vehicleId) async {
    final env = await _client.get(
      ApiPaths.partnerVehicleById(vehicleId),
      parser: (raw) => VehicleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<VehicleModel> updateVehicle(
    String vehicleId, {
    String? make,
    String? model,
    int? manufacturingYear,
    String? rcNumber,
  }) async {
    final env = await _client.patch(
      ApiPaths.partnerVehicleById(vehicleId),
      data: {
        if (make != null && make.trim().isNotEmpty) 'make': make.trim(),
        if (model != null && model.trim().isNotEmpty) 'model': model.trim(),
        'manufacturingYear': ?manufacturingYear,
        if (rcNumber != null && rcNumber.trim().isNotEmpty) 'rcNumber': rcNumber.trim(),
      },
      parser: (raw) => VehicleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<VehicleModel> setPrimaryVehicle(String vehicleId) async {
    final env = await _client.patch(
      ApiPaths.partnerVehiclePrimary(vehicleId),
      parser: (raw) => VehicleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<VehicleModel> setVehicleStatus(String vehicleId, bool isActive) async {
    final env = await _client.patch(
      ApiPaths.partnerVehicleStatus(vehicleId),
      data: {'isActive': isActive},
      parser: (raw) => VehicleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<VehicleDocumentModel> uploadVehicleDocument({
    required String vehicleId,
    required String documentType,
    String? expiryDate,
    required MultipartFile file,
  }) async {
    final formData = FormData.fromMap({
      'documentType': documentType,
      if (expiryDate != null && expiryDate.trim().isNotEmpty) 'expiryDate': expiryDate.trim(),
      'file': file,
    });
    final env = await _client.uploadMultipart(
      ApiPaths.partnerVehicleDocuments(vehicleId),
      formData: formData,
      parser: (raw) => VehicleDocumentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  // ---- Team: Drivers ----
  Future<DriverInvitationModel> inviteDriver({
    required String invitedMobile,
    String? driverName,
    String? notes,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerDriverInvitations,
      data: {
        'invitedMobile': AppValidators.normalizeIndianMobile(invitedMobile),
        if (driverName != null && driverName.trim().isNotEmpty) 'driverName': driverName.trim(),
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
      parser: (raw) => DriverInvitationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<DriverInvitationModel>> listDriverInvitations() async {
    final env = await _client.get(
      ApiPaths.partnerDriverInvitations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverInvitationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> revokeDriverInvitation(String id, String reason) async {
    await _client.post(
      ApiPaths.revokePartnerDriverInvitation(id),
      data: {'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<List<DriverAffiliationModel>> listAffiliatedDrivers() async {
    final env = await _client.get(
      ApiPaths.partnerDriverAffiliations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverAffiliationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> terminateDriverAffiliation(String id, String reason) async {
    await _client.post(
      ApiPaths.terminatePartnerDriverAffiliation(id),
      data: {'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<DriverAssignmentModel> scheduleDriverShift({
    required String driverId,
    required String vehicleId,
    required DateTime startTime,
    DateTime? endTime,
    String? notes,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerDriverAssignments,
      data: {
        'driverId': driverId,
        'vehicleId': vehicleId,
        'startTime': startTime.toUtc().toIso8601String(),
        if (endTime != null) 'endTime': endTime.toUtc().toIso8601String(),
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
      parser: (raw) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<DriverAssignmentModel>> listPartnerDriverAssignments() async {
    final env = await _client.get(
      ApiPaths.partnerDriverAssignments,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<DriverAssignmentModel> cancelDriverAssignment(
    String assignmentId,
    String reason,
  ) async {
    final env = await _client.post(
      ApiPaths.cancelPartnerDriverAssignment(assignmentId),
      data: {'reason': reason.trim()},
      parser: (raw) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverAssignmentModel> approveDriverCancellation(
    String assignmentId, {
    required String driverCancellationReason,
    String? ownerApprovalNotes,
  }) async {
    final env = await _client.post(
      ApiPaths.approveDriverCancellation(assignmentId),
      data: {
        'driverCancellationReason': driverCancellationReason.trim(),
        if (ownerApprovalNotes != null && ownerApprovalNotes.trim().isNotEmpty)
          'ownerApprovalNotes': ownerApprovalNotes.trim(),
      },
      parser: (raw) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  // ---- Team: Workers ----
  Future<WorkerInvitationModel> inviteWorker({
    required String invitedMobile,
    String? workerName,
    String? proposedRole,
    String? notes,
  }) async {
    final env = await _client.post(
      ApiPaths.partnerWorkerInvitations,
      data: {
        'invitedMobile': AppValidators.normalizeIndianMobile(invitedMobile),
        if (workerName != null && workerName.trim().isNotEmpty) 'workerName': workerName.trim(),
        if (proposedRole != null && proposedRole.trim().isNotEmpty)
          'proposedRole': proposedRole.trim(),
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
      parser: (raw) => WorkerInvitationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<WorkerInvitationModel>> listWorkerInvitations() async {
    final env = await _client.get(
      ApiPaths.partnerWorkerInvitations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerInvitationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<WorkerInvitationModel> resendWorkerInvitation(String id) async {
    final env = await _client.post(
      ApiPaths.resendPartnerWorkerInvitation(id),
      parser: (raw) => WorkerInvitationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<void> revokeWorkerInvitation(String id, String reason) async {
    await _client.post(
      ApiPaths.revokePartnerWorkerInvitation(id),
      data: {'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<List<WorkerAffiliationModel>> listAffiliatedWorkers() async {
    final env = await _client.get(
      ApiPaths.partnerWorkerAffiliations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerAffiliationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> terminateWorkerAffiliation(String id, String reason) async {
    await _client.post(
      ApiPaths.terminatePartnerWorkerAffiliation(id),
      data: {'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  // ---- Tracking, Dispatch Offers & Wallet ----
  Future<PartnerAvailabilityState> toggleAvailability(bool isOnline) async {
    final env = await _client.post(
      ApiPaths.trackingAvailability,
      data: {'isOnline': isOnline},
      parser: (raw) =>
          PartnerAvailabilityState.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<void> updateLocation({
    required double latitude,
    required double longitude,
    String? bookingId,
  }) async {
    await _client.post(
      ApiPaths.trackingLocation,
      data: {
        'latitude': latitude,
        'longitude': longitude,
        'bookingId': ?bookingId,
      },
      parser: (raw) => raw,
    );
  }

  Future<List<DispatchOfferModel>> listPartnerOffers() async {
    final env = await _client.get(
      ApiPaths.partnerOffers,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DispatchOfferModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> acceptPartnerOffer(String assignmentId) async {
    await _client.post(ApiPaths.acceptPartnerOffer(assignmentId), parser: (raw) => raw);
  }

  Future<void> rejectPartnerOffer(String assignmentId, {String? reason}) async {
    await _client.post(
      ApiPaths.rejectPartnerOffer(assignmentId),
      data: {if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<PaginatedResult<BookingModel>> listBookings({int page = 1, String? status}) async {
    final env = await _client.get(
      ApiPaths.bookings,
      queryParameters: {
        'page': page,
        'limit': 20,
        if (status != null && status.isNotEmpty) 'status': status,
      },
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => BookingModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return PaginatedResult(
      items: env.data,
      meta: env.meta != null
          ? PaginationMeta.fromJson(env.meta!)
          : PaginationMeta(total: env.data.length, page: page, limit: 20, totalPages: 1),
    );
  }

  Future<BookingModel> transitionBookingStatus(
    String bookingId,
    String status, {
    String? comment,
  }) async {
    final env = await _client.patch(
      ApiPaths.bookingStatus(bookingId),
      data: {
        'status': status,
        if (comment != null && comment.trim().isNotEmpty) 'comment': comment.trim(),
      },
      parser: (raw) => BookingModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<PartnerWalletModel> getWallet() async {
    final env = await _client.get(
      ApiPaths.partnerWallet,
      parser: (raw) => PartnerWalletModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<void> withdrawFromWallet({
    required double amount,
    String? description,
  }) async {
    await _client.post(
      ApiPaths.partnerWalletWithdraw,
      data: {
        'amount': amount,
        if (description != null && description.trim().isNotEmpty)
          'description': description.trim(),
      },
      parser: (raw) => raw,
    );
  }
}
