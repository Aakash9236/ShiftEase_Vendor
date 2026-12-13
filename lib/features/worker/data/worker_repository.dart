import 'package:vendor_app/core/core.dart';
import 'package:dio/dio.dart';

import '../../shared/models/vendor_models.dart';

class WorkerRepository {
  WorkerRepository(this._client);

  final ApiClient _client;

  Future<WorkerInvitationModel> lookupInvitationByToken(String token) async {
    final env = await _client.post(
      ApiPaths.workerInvitationLookup,
      data: {'token': token.trim()},
      parser: (raw) => WorkerInvitationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerInvitationModel> getPublicInvitation(String token) async {
    final env = await _client.get(
      ApiPaths.workerInvitationPublic(token.trim()),
      parser: (raw) => WorkerInvitationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerProfileModel> getOrCreateMe() async {
    final env = await _client.get(
      ApiPaths.workerMe,
      parser: (raw) => WorkerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerStatusSummary> getStatusSummary() async {
    final env = await _client.get(
      ApiPaths.workerStatus,
      parser: (raw) => WorkerStatusSummary.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerProfileModel> updateProfile({
    String? firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? bio,
    int? experienceYears,
    String? workerType,
    String? primaryCityId,
  }) async {
    final env = await _client.put(
      ApiPaths.workerMe,
      data: {
        if (firstName != null && firstName.trim().isNotEmpty) 'firstName': firstName.trim(),
        if (lastName != null) 'lastName': lastName.trim(),
        if (dateOfBirth != null && dateOfBirth.trim().isNotEmpty) 'dateOfBirth': dateOfBirth.trim(),
        'gender': ?gender,
        if (bio != null) 'bio': bio.trim(),
        'experienceYears': ?experienceYears,
        'workerType': ?workerType,
        if (primaryCityId != null && primaryCityId.isNotEmpty) 'primaryCityId': primaryCityId,
      },
      parser: (raw) => WorkerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerProfileModel> submitApplication() async {
    final env = await _client.post(
      ApiPaths.workerSubmit,
      parser: (raw) => WorkerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerProfileModel> resubmitApplication() async {
    final env = await _client.post(
      ApiPaths.workerResubmit,
      parser: (raw) => WorkerProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<WorkerDocumentModel>> listDocuments() async {
    final env = await _client.get(
      ApiPaths.workerDocuments,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerDocumentModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<WorkerDocumentModel> uploadDocument({
    required String documentType,
    String? documentNumber,
    String? expiryDate,
    required MultipartFile file,
  }) async {
    final formData = FormData.fromMap({
      'documentType': documentType,
      if (documentNumber != null && documentNumber.trim().isNotEmpty)
        'documentNumber': documentNumber.trim(),
      if (expiryDate != null && expiryDate.trim().isNotEmpty) 'expiryDate': expiryDate.trim(),
      'file': file,
    });
    final env = await _client.uploadMultipart(
      ApiPaths.workerDocuments,
      formData: formData,
      parser: (raw) => WorkerDocumentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerDocumentModel> replaceDocument({
    required String docId,
    String? documentType,
    String? expiryDate,
    required MultipartFile file,
  }) async {
    final formData = FormData.fromMap({
      if (documentType != null && documentType.trim().isNotEmpty)
        'documentType': documentType.trim(),
      if (expiryDate != null && expiryDate.trim().isNotEmpty) 'expiryDate': expiryDate.trim(),
      'file': file,
    });
    final env = await _client.uploadMultipart(
      ApiPaths.workerDocumentById(docId),
      method: 'PUT',
      formData: formData,
      parser: (raw) => WorkerDocumentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerDocumentModel> getDocumentDetails(String docId) async {
    final env = await _client.get(
      ApiPaths.workerDocumentById(docId),
      parser: (raw) => WorkerDocumentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<WorkerSkillModel>> listSkills() async {
    final env = await _client.get(
      ApiPaths.workerSkills,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerSkillModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<WorkerSkillModel> addSkill({
    required String serviceCategoryId,
    int experienceYears = 0,
  }) async {
    final env = await _client.post(
      ApiPaths.workerSkills,
      data: {'serviceCategoryId': serviceCategoryId, 'experienceYears': experienceYears},
      parser: (raw) => WorkerSkillModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<void> removeSkill(String skillId) async {
    await _client.delete(ApiPaths.workerSkillById(skillId), parser: (raw) => raw);
  }

  Future<List<WorkerInvitationModel>> listInvitations() async {
    final env = await _client.get(
      ApiPaths.workerInvitations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerInvitationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> acceptInvitation(String idOrToken, {String? notes}) async {
    await _client.post(
      ApiPaths.acceptWorkerInvitation(idOrToken),
      data: {if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim()},
      parser: (raw) => raw,
    );
  }

  Future<void> rejectInvitation(String id, {String? reason}) async {
    await _client.post(
      ApiPaths.rejectWorkerInvitation(id),
      data: {if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<List<WorkerAffiliationModel>> listAffiliations() async {
    final env = await _client.get(
      ApiPaths.workerAffiliations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerAffiliationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<List<WorkerAffiliationModel>> getAffiliationHistory({
    int page = 1,
    int limit = 20,
  }) async {
    final env = await _client.get(
      ApiPaths.workerAffiliationsHistory,
      queryParameters: {'page': page, 'limit': limit},
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => WorkerAffiliationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> terminateAffiliation(String id, String reason) async {
    await _client.post(
      ApiPaths.terminateWorkerAffiliation(id),
      data: {'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<WorkerAvailabilityModel> getAvailability() async {
    final env = await _client.get(
      ApiPaths.workerAvailability,
      parser: (raw) => WorkerAvailabilityModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerAvailabilityModel> updateDutyStatus({
    required bool isOnline,
    double? latitude,
    double? longitude,
  }) async {
    final env = await _client.patch(
      ApiPaths.workerDutyStatus,
      data: {
        'isOnline': isOnline,
        'latitude': ?latitude,
        'longitude': ?longitude,
      },
      parser: (raw) => WorkerAvailabilityModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<WorkerAvailabilityModel> sendHeartbeat({double? latitude, double? longitude}) async {
    final env = await _client.post(
      ApiPaths.workerHeartbeat,
      data: {
        'latitude': ?latitude,
        'longitude': ?longitude,
      },
      parser: (raw) => WorkerAvailabilityModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<DispatchOfferModel>> listWorkerOffers() async {
    final env = await _client.get(
      ApiPaths.workerOffers,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DispatchOfferModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> acceptWorkerOffer(String assignmentId) async {
    await _client.post(ApiPaths.acceptWorkerOffer(assignmentId), parser: (raw) => raw);
  }

  Future<void> rejectWorkerOffer(String assignmentId, {String? reason}) async {
    await _client.post(
      ApiPaths.rejectWorkerOffer(assignmentId),
      data: {if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim()},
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
}
