import 'package:vendor_app/core/core.dart';

import '../../shared/models/vendor_models.dart';

class AdminGovernanceRepository {
  AdminGovernanceRepository(this._client);

  final ApiClient _client;

  Future<VerificationQueueSummary> getQueueSummary() async {
    final env = await _client.get(
      ApiPaths.adminQueueSummary,
      parser: (raw) =>
          VerificationQueueSummary.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<PartnerProfileModel>> listPendingPartners() async {
    final env = await _client.get(
      ApiPaths.adminPartnersPending,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => PartnerProfileModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<Map<String, dynamic>> getPartnerDossier(String id) async {
    final env = await _client.get(
      ApiPaths.adminPartnerById(id),
      parser: (raw) => Map<String, dynamic>.from(raw! as Map),
    );
    return env.data;
  }

  Future<void> verifyPartnerDoc(String id) async =>
      _client.patch(ApiPaths.adminVerifyPartnerDoc(id), parser: (raw) => raw);

  Future<void> rejectPartnerDoc(String id, String reason) async =>
      _client.patch(ApiPaths.adminRejectPartnerDoc(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> approvePartner(String id) async =>
      _client.patch(ApiPaths.adminApprovePartner(id), parser: (raw) => raw);

  Future<void> rejectPartner(String id, String reason) async =>
      _client.patch(ApiPaths.adminRejectPartner(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> suspendPartner(String id, String reason) async =>
      _client.patch(ApiPaths.adminSuspendPartner(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> verifyPartnerSkill(String skillId) async =>
      _client.patch(ApiPaths.adminVerifyPartnerSkill(skillId), parser: (raw) => raw);

  Future<void> rejectPartnerSkill(String skillId) async =>
      _client.patch(ApiPaths.adminRejectPartnerSkill(skillId), parser: (raw) => raw);

  Future<List<Map<String, dynamic>>> listPendingVehicles() async {
    final env = await _client.get(
      ApiPaths.adminVehiclesPending,
      parser: (raw) => (raw as List<dynamic>).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
    );
    return env.data;
  }

  Future<Map<String, dynamic>> getVehicleDossier(String id) async {
    final env = await _client.get(
      ApiPaths.adminVehicleById(id),
      parser: (raw) => Map<String, dynamic>.from(raw! as Map),
    );
    return env.data;
  }

  Future<void> verifyVehicleDoc(String docId) async =>
      _client.post(ApiPaths.adminVerifyVehicleDoc(docId), parser: (raw) => raw);

  Future<void> rejectVehicleDoc(String docId, String reason) async =>
      _client.post(ApiPaths.adminRejectVehicleDoc(docId), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> approveVehicle(String id) async =>
      _client.patch(ApiPaths.adminApproveVehicle(id), parser: (raw) => raw);

  Future<void> rejectVehicle(String id, String reason) async =>
      _client.patch(ApiPaths.adminRejectVehicle(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> suspendVehicle(String id, String reason) async =>
      _client.patch(ApiPaths.adminSuspendVehicle(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> reactivateVehicle(String id) async =>
      _client.patch(ApiPaths.adminReactivateVehicle(id), parser: (raw) => raw);

  Future<void> transferVehicleOwnership(
    String vehicleId, {
    required String targetPartnerId,
    required String transferReason,
    String? newOwnershipType,
    String? newOwnerName,
  }) async {
    await _client.post(
      ApiPaths.adminVehicleTransfer(vehicleId),
      data: {
        'targetPartnerId': targetPartnerId.trim(),
        'transferReason': transferReason.trim(),
        if (newOwnershipType != null && newOwnershipType.isNotEmpty)
          'newOwnershipType': newOwnershipType,
        if (newOwnerName != null && newOwnerName.trim().isNotEmpty)
          'newOwnerName': newOwnerName.trim(),
      },
      parser: (raw) => raw,
    );
  }

  Future<List<Map<String, dynamic>>> listPendingDrivers() async {
    final env = await _client.get(
      ApiPaths.adminDriversPending,
      parser: (raw) => (raw as List<dynamic>).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
    );
    return env.data;
  }

  Future<Map<String, dynamic>> getDriverDossier(String id) async {
    final env = await _client.get(
      ApiPaths.adminDriverById(id),
      parser: (raw) => Map<String, dynamic>.from(raw! as Map),
    );
    return env.data;
  }

  Future<void> verifyDriverDoc(String docId) async =>
      _client.post(ApiPaths.adminVerifyDriverDoc(docId), parser: (raw) => raw);

  Future<void> rejectDriverDoc(String docId, String reason) async =>
      _client.post(ApiPaths.adminRejectDriverDoc(docId), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> approveDriver(String id) async =>
      _client.post(ApiPaths.adminApproveDriver(id), data: const {}, parser: (raw) => raw);

  Future<void> rejectDriver(String id, String reason) async =>
      _client.post(ApiPaths.adminRejectDriver(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> suspendDriver(String id, String reason) async =>
      _client.post(ApiPaths.adminSuspendDriver(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> reactivateDriver(String id) async =>
      _client.post(ApiPaths.adminReactivateDriver(id), parser: (raw) => raw);

  Future<List<Map<String, dynamic>>> listWorkers({
    String? approvalStatus,
    String? workerType,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    final env = await _client.get(
      ApiPaths.adminWorkers,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (approvalStatus != null && approvalStatus.isNotEmpty)
          'approvalStatus': approvalStatus,
        if (workerType != null && workerType.isNotEmpty) 'workerType': workerType,
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      },
      parser: (raw) => (raw as List<dynamic>).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
    );
    return env.data;
  }

  Future<List<Map<String, dynamic>>> listPendingWorkers() async {
    final env = await _client.get(
      ApiPaths.adminWorkersPending,
      parser: (raw) => (raw as List<dynamic>).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
    );
    return env.data;
  }

  Future<Map<String, dynamic>> getWorkerDossier(String id) async {
    final env = await _client.get(
      ApiPaths.adminWorkerById(id),
      parser: (raw) => Map<String, dynamic>.from(raw! as Map),
    );
    return env.data;
  }

  Future<void> verifyWorkerDoc(String docId) async =>
      _client.post(ApiPaths.adminVerifyWorkerDoc(docId), parser: (raw) => raw);

  Future<void> rejectWorkerDoc(String docId, String reason) async =>
      _client.post(ApiPaths.adminRejectWorkerDoc(docId), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> verifyWorkerSkill(String skillId) async =>
      _client.post(ApiPaths.adminVerifyWorkerSkill(skillId), parser: (raw) => raw);

  Future<void> rejectWorkerSkill(String skillId, String reason) async =>
      _client.post(ApiPaths.adminRejectWorkerSkill(skillId), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> approveWorker(String id) async =>
      _client.post(ApiPaths.adminApproveWorker(id), data: const {}, parser: (raw) => raw);

  Future<void> rejectWorker(String id, String reason) async =>
      _client.post(ApiPaths.adminRejectWorker(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> suspendWorker(String id, String reason) async =>
      _client.post(ApiPaths.adminSuspendWorker(id), data: {'reason': reason}, parser: (raw) => raw);

  Future<void> reactivateWorker(String id) async =>
      _client.post(ApiPaths.adminReactivateWorker(id), parser: (raw) => raw);

  // Dynamic KYC Configuration
  Future<List<KycDocumentTypeModel>> listKycDocumentTypes() async {
    final env = await _client.get(
      ApiPaths.adminKycDocumentTypes,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => KycDocumentTypeModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<KycDocumentTypeModel> createKycDocumentType({
    required String typeCode,
    required String typeName,
    String? description,
    bool requiresExpiryDate = false,
  }) async {
    final env = await _client.post(
      ApiPaths.adminKycDocumentTypes,
      data: {
        'typeCode': typeCode.trim().toUpperCase(),
        'typeName': typeName.trim(),
        if (description != null && description.trim().isNotEmpty)
          'description': description.trim(),
        'requiresExpiryDate': requiresExpiryDate,
      },
      parser: (raw) => KycDocumentTypeModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<KycRequirementRuleModel>> listKycRules() async {
    final env = await _client.get(
      ApiPaths.adminKycRules,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => KycRequirementRuleModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<KycRequirementRuleModel> upsertKycRule({
    required String roleName,
    required String profileType,
    required String documentTypeId,
    bool isMandatory = true,
  }) async {
    final env = await _client.post(
      ApiPaths.adminKycRules,
      data: {
        'roleName': roleName,
        'profileType': profileType,
        'documentTypeId': documentTypeId,
        'isMandatory': isMandatory,
      },
      parser: (raw) =>
          KycRequirementRuleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<KycRequirementRuleModel> updateKycRule(
    String id, {
    bool? isMandatory,
    int? validityDays,
    bool? isActive,
  }) async {
    final env = await _client.patch(
      ApiPaths.adminKycRuleById(id),
      data: {
        'isMandatory': ?isMandatory,
        'validityDays': ?validityDays,
        'isActive': ?isActive,
      },
      parser: (raw) =>
          KycRequirementRuleModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<void> deleteKycRule(String id) async =>
      _client.delete(ApiPaths.adminKycRuleById(id), parser: (raw) => raw);

  Future<List<PermissionModel>> listPermissions() async {
    final env = await _client.get(
      ApiPaths.adminPermissions,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => PermissionModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> assignPermissionToRole(
    String roleId,
    String permissionCode,
  ) async {
    await _client.post(
      ApiPaths.adminRolePermissions(roleId),
      data: {'permissionCode': permissionCode.trim()},
      parser: (raw) => raw,
    );
  }

  Future<void> assignUserRole(String userId, String role) async {
    await _client.post(
      ApiPaths.adminUserRoles(userId),
      data: {'role': role.trim().toUpperCase()},
      parser: (raw) => raw,
    );
  }

  Future<void> revokeUserRole(String userId, String roleName) async {
    await _client.delete(
      ApiPaths.adminUserRoleRevoke(userId, roleName.trim().toUpperCase()),
      parser: (raw) => raw,
    );
  }

  Future<PaginatedResult<BookingModel>> listBookings({
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    final env = await _client.get(
      ApiPaths.bookings,
      queryParameters: {
        'page': page,
        'limit': limit,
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
          : PaginationMeta(total: env.data.length, page: page, limit: limit, totalPages: 1),
    );
  }

  Future<void> refundPayment(
    String paymentId, {
    required double refundAmount,
    required String refundReason,
  }) async {
    await _client.post(
      ApiPaths.refundPayment(paymentId),
      data: {
        'refundAmount': refundAmount,
        'refundReason': refundReason.trim(),
      },
      parser: (raw) => raw,
    );
  }

  Future<void> dispatchBooking(
    String bookingId, {
    bool includeWorkers = true,
    double radiusKm = 15,
  }) async {
    await _client.post(
      ApiPaths.bookingDispatch(bookingId),
      data: {'includeWorkers': includeWorkers, 'radiusKm': radiusKm},
      parser: (raw) => raw,
    );
  }
}
