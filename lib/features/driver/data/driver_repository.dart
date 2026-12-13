import 'package:vendor_app/core/core.dart';
import 'package:dio/dio.dart';

import '../../shared/models/vendor_models.dart';

class DriverRepository {
  DriverRepository(this._client);

  final ApiClient _client;

  Future<DriverInvitationModel> getPublicInvitation(String token) async {
    final env = await _client.get(
      ApiPaths.driverInvitationPublic(token.trim()),
      parser: (raw) => DriverInvitationModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverProfileModel> getOrCreateMe() async {
    final env = await _client.get(
      ApiPaths.driverMe,
      parser: (raw) => DriverProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverProfileModel> updateProfile({
    String? firstName,
    String? lastName,
    String? dateOfBirth,
    String? gender,
    String? bio,
    int? experienceYears,
    String? licenceNumber,
    List<String>? licenceClasses,
    String? licenceExpiryDate,
    String? issuingAuthority,
  }) async {
    final env = await _client.put(
      ApiPaths.driverMe,
      data: {
        if (firstName != null && firstName.trim().isNotEmpty) 'firstName': firstName.trim(),
        if (lastName != null) 'lastName': lastName.trim(),
        if (dateOfBirth != null && dateOfBirth.trim().isNotEmpty) 'dateOfBirth': dateOfBirth.trim(),
        'gender': ?gender,
        if (bio != null) 'bio': bio.trim(),
        'experienceYears': ?experienceYears,
        if (licenceNumber != null && licenceNumber.trim().isNotEmpty)
          'licenceNumber': licenceNumber.trim(),
        'licenceClasses': ?licenceClasses,
        if (licenceExpiryDate != null && licenceExpiryDate.trim().isNotEmpty)
          'licenceExpiryDate': licenceExpiryDate.trim(),
        if (issuingAuthority != null && issuingAuthority.trim().isNotEmpty)
          'issuingAuthority': issuingAuthority.trim(),
      },
      parser: (raw) => DriverProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverProfileModel> submitApplication() async {
    final env = await _client.post(
      ApiPaths.driverSubmit,
      parser: (raw) => DriverProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverProfileModel> resubmitApplication() async {
    final env = await _client.post(
      ApiPaths.driverResubmit,
      parser: (raw) => DriverProfileModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<DriverDocumentModel>> listDocuments() async {
    final env = await _client.get(
      ApiPaths.driverDocuments,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverDocumentModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<DriverDocumentModel> uploadDocument({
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
      ApiPaths.driverDocuments,
      formData: formData,
      parser: (raw) => DriverDocumentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<DriverInvitationModel>> listInvitations() async {
    final env = await _client.get(
      ApiPaths.driverInvitations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverInvitationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> acceptInvitation(String idOrToken) async {
    await _client.post(ApiPaths.acceptDriverInvitation(idOrToken), parser: (raw) => raw);
  }

  Future<void> rejectInvitation(String id, {String? reason}) async {
    await _client.post(
      ApiPaths.rejectDriverInvitation(id),
      data: {if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<List<DriverAffiliationModel>> listAffiliations() async {
    final env = await _client.get(
      ApiPaths.driverAffiliations,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverAffiliationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<void> terminateAffiliation(String id, String reason) async {
    await _client.post(
      ApiPaths.terminateDriverAffiliation(id),
      data: {'reason': reason.trim()},
      parser: (raw) => raw,
    );
  }

  Future<List<DriverAssignmentModel>> listAssignments() async {
    final env = await _client.get(
      ApiPaths.driverAssignments,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }

  Future<DriverAssignmentModel> startShift(
    String id, {
    bool confirmVehiclePossession = true,
    double? initialOdometerReading,
  }) async {
    final env = await _client.post(
      ApiPaths.driverStartShift(id),
      data: {
        'confirmVehiclePossession': confirmVehiclePossession,
        'initialOdometerReading': ?initialOdometerReading,
      },
      parser: (raw) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverAssignmentModel> completeShift(String id, {String? notes}) async {
    final env = await _client.post(
      ApiPaths.driverCompleteShift(id),
      data: {if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim()},
      parser: (raw) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverAssignmentModel> cancelShift(String id, String reason) async {
    final env = await _client.post(
      ApiPaths.driverCancelShift(id),
      data: {'reason': reason.trim()},
      parser: (raw) => DriverAssignmentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverAvailabilityModel> updateDutyStatus(bool isOnline) async {
    final env = await _client.patch(
      ApiPaths.driverDutyStatus,
      data: {'isOnline': isOnline},
      parser: (raw) => DriverAvailabilityModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<DriverAvailabilityModel> sendHeartbeat({double? latitude, double? longitude}) async {
    final env = await _client.post(
      ApiPaths.driverHeartbeat,
      data: {
        'latitude': ?latitude,
        'longitude': ?longitude,
      },
      parser: (raw) => DriverAvailabilityModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }
}
