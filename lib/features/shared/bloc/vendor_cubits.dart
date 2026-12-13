import 'package:vendor_app/core/core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../admin_governance/data/admin_governance_repository.dart';
import '../../driver/data/driver_repository.dart';
import '../../partner/data/partner_repository.dart';
import '../../worker/data/worker_repository.dart';
import '../data/vendor_notifications_repository.dart';
import '../models/vendor_models.dart';

String _extractErr(Object e) => e is AppException ? e.message : e.toString();

Future<T> _safeCall<T>(Future<T> Function() fn, T fallback) async {
  try {
    return await fn();
  } catch (_) {
    return fallback;
  }
}

class VendorNavCubit extends Cubit<int> {
  VendorNavCubit() : super(0);

  void selectTab(int index) {
    if (index != state) emit(index);
  }

  void reset() => emit(0);
}

class VendorWorkspaceState extends Equatable {
  const VendorWorkspaceState({
    this.loading = false,
    this.error,
    this.roles = const [],
    this.categories = const [],
    this.cities = const [],
    this.notifications = const [],
    this.notificationsMeta =
        const PaginationMeta(total: 0, page: 1, limit: 25, totalPages: 1),
    this.ratings,
  });

  final bool loading;
  final String? error;
  final List<UserRoleItem> roles;
  final List<ServiceCategoryModel> categories;
  final List<CityModel> cities;
  final List<AppNotificationModel> notifications;
  final PaginationMeta notificationsMeta;
  final UserRatingsSummaryModel? ratings;

  int get unreadCount => notificationsMeta.unreadCount ?? 0;

  VendorWorkspaceState copyWith({
    bool? loading,
    String? error,
    bool clearError = false,
    List<UserRoleItem>? roles,
    List<ServiceCategoryModel>? categories,
    List<CityModel>? cities,
    List<AppNotificationModel>? notifications,
    PaginationMeta? notificationsMeta,
    UserRatingsSummaryModel? ratings,
  }) {
    return VendorWorkspaceState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      roles: roles ?? this.roles,
      categories: categories ?? this.categories,
      cities: cities ?? this.cities,
      notifications: notifications ?? this.notifications,
      notificationsMeta: notificationsMeta ?? this.notificationsMeta,
      ratings: ratings ?? this.ratings,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        roles,
        categories,
        cities,
        notifications,
        notificationsMeta,
        ratings,
      ];
}

class VendorWorkspaceCubit extends Cubit<VendorWorkspaceState> {
  VendorWorkspaceCubit({
    required AuthRepository authRepo,
    required LocationsRepository locationsRepo,
    required VendorNotificationsRepository notificationsRepo,
  })  : _authRepo = authRepo,
        _locationsRepo = locationsRepo,
        _notificationsRepo = notificationsRepo,
        super(const VendorWorkspaceState());

  final AuthRepository _authRepo;
  final LocationsRepository _locationsRepo;
  final VendorNotificationsRepository _notificationsRepo;

  Future<void> loadAll({String? userId}) async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final results = await Future.wait([
        _safeCall(_authRepo.getMyRoles, const <UserRoleItem>[]),
        _safeCall(_notificationsRepo.getCategories, const <ServiceCategoryModel>[]),
        _safeCall(_locationsRepo.getActiveCities, const <CityModel>[]),
        _safeCall(
          () => _notificationsRepo.listNotifications(page: 1),
          const PaginatedResult<AppNotificationModel>(
            items: [],
            meta: PaginationMeta(total: 0, page: 1, limit: 25, totalPages: 1),
          ),
        ),
        if (userId != null && userId.isNotEmpty)
          _safeCall<UserRatingsSummaryModel?>(
            () => _notificationsRepo.getUserRatings(userId),
            null,
          )
        else
          Future<UserRatingsSummaryModel?>.value(null),
      ]);

      final notifPage = results[3] as PaginatedResult<AppNotificationModel>;
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            roles: results[0] as List<UserRoleItem>,
            categories: results[1] as List<ServiceCategoryModel>,
            cities: results[2] as List<CityModel>,
            notifications: notifPage.items,
            notificationsMeta: notifPage.meta,
            ratings: results[4] as UserRatingsSummaryModel?,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            error: _extractErr(e),
          ),
        );
      }
    }
  }

  Future<void> loadNotifications({int page = 1}) async {
    try {
      final res = await _notificationsRepo.listNotifications(page: page);
      if (!isClosed) {
        emit(
          state.copyWith(
            notifications: res.items,
            notificationsMeta: res.meta,
          ),
        );
      }
    } catch (_) {}
  }

  Future<void> markNotificationRead(String id) async {
    try {
      await _notificationsRepo.markRead(id);
      await loadNotifications();
    } catch (_) {}
  }

  Future<void> markAllNotificationsRead() async {
    try {
      await _notificationsRepo.markAllRead();
      await loadNotifications();
    } catch (_) {}
  }

  void clear() => emit(const VendorWorkspaceState());
}

// =============================================================================
// PARTNER HUB CUBIT
// =============================================================================

class PartnerHubState extends Equatable {
  const PartnerHubState({
    this.loading = false,
    this.error,
    this.profile,
    this.documents = const [],
    this.skills = const [],
    this.serviceAreas = const [],
    this.vehicleTypes = const [],
    this.vehicles = const [],
    this.driverInvitations = const [],
    this.affiliatedDrivers = const [],
    this.driverAssignments = const [],
    this.workerInvitations = const [],
    this.affiliatedWorkers = const [],
    this.offers = const [],
    this.bookings = const [],
    this.bookingsMeta =
        const PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
    this.wallet,
  });

  final bool loading;
  final String? error;
  final PartnerProfileModel? profile;
  final List<PartnerDocumentModel> documents;
  final List<PartnerSkillModel> skills;
  final List<PartnerServiceAreaModel> serviceAreas;
  final List<VehicleTypeModel> vehicleTypes;
  final List<VehicleModel> vehicles;
  final List<DriverInvitationModel> driverInvitations;
  final List<DriverAffiliationModel> affiliatedDrivers;
  final List<DriverAssignmentModel> driverAssignments;
  final List<WorkerInvitationModel> workerInvitations;
  final List<WorkerAffiliationModel> affiliatedWorkers;
  final List<DispatchOfferModel> offers;
  final List<BookingModel> bookings;
  final PaginationMeta bookingsMeta;
  final PartnerWalletModel? wallet;

  PartnerHubState copyWith({
    bool? loading,
    String? error,
    bool clearError = false,
    PartnerProfileModel? profile,
    bool clearProfile = false,
    List<PartnerDocumentModel>? documents,
    List<PartnerSkillModel>? skills,
    List<PartnerServiceAreaModel>? serviceAreas,
    List<VehicleTypeModel>? vehicleTypes,
    List<VehicleModel>? vehicles,
    List<DriverInvitationModel>? driverInvitations,
    List<DriverAffiliationModel>? affiliatedDrivers,
    List<DriverAssignmentModel>? driverAssignments,
    List<WorkerInvitationModel>? workerInvitations,
    List<WorkerAffiliationModel>? affiliatedWorkers,
    List<DispatchOfferModel>? offers,
    List<BookingModel>? bookings,
    PaginationMeta? bookingsMeta,
    PartnerWalletModel? wallet,
  }) {
    return PartnerHubState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      profile: clearProfile ? null : (profile ?? this.profile),
      documents: documents ?? this.documents,
      skills: skills ?? this.skills,
      serviceAreas: serviceAreas ?? this.serviceAreas,
      vehicleTypes: vehicleTypes ?? this.vehicleTypes,
      vehicles: vehicles ?? this.vehicles,
      driverInvitations: driverInvitations ?? this.driverInvitations,
      affiliatedDrivers: affiliatedDrivers ?? this.affiliatedDrivers,
      driverAssignments: driverAssignments ?? this.driverAssignments,
      workerInvitations: workerInvitations ?? this.workerInvitations,
      affiliatedWorkers: affiliatedWorkers ?? this.affiliatedWorkers,
      offers: offers ?? this.offers,
      bookings: bookings ?? this.bookings,
      bookingsMeta: bookingsMeta ?? this.bookingsMeta,
      wallet: wallet ?? this.wallet,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        profile,
        documents,
        skills,
        serviceAreas,
        vehicleTypes,
        vehicles,
        driverInvitations,
        affiliatedDrivers,
        driverAssignments,
        workerInvitations,
        affiliatedWorkers,
        offers,
        bookings,
        bookingsMeta,
        wallet,
      ];
}

class PartnerHubCubit extends Cubit<PartnerHubState> {
  PartnerHubCubit(this._repo) : super(const PartnerHubState());

  final PartnerRepository _repo;

  Future<void> loadAll() async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final profile = await _safeCall<PartnerProfileModel?>(_repo.getProfile, null);
      final results = await Future.wait([
        _safeCall(_repo.getDocuments, const <PartnerDocumentModel>[]),
        _safeCall(_repo.getSkills, const <PartnerSkillModel>[]),
        _safeCall(_repo.getServiceAreas, const <PartnerServiceAreaModel>[]),
        _safeCall(_repo.getVehicleTypes, const <VehicleTypeModel>[]),
        _safeCall(_repo.listVehicles, const <VehicleModel>[]),
        _safeCall(_repo.listDriverInvitations, const <DriverInvitationModel>[]),
        _safeCall(_repo.listAffiliatedDrivers, const <DriverAffiliationModel>[]),
        _safeCall(_repo.listPartnerDriverAssignments, const <DriverAssignmentModel>[]),
        _safeCall(_repo.listWorkerInvitations, const <WorkerInvitationModel>[]),
        _safeCall(_repo.listAffiliatedWorkers, const <WorkerAffiliationModel>[]),
        _safeCall(_repo.listPartnerOffers, const <DispatchOfferModel>[]),
        _safeCall(
          () => _repo.listBookings(page: 1),
          const PaginatedResult<BookingModel>(
            items: [],
            meta: PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
          ),
        ),
        _safeCall<PartnerWalletModel?>(_repo.getWallet, null),
      ]);

      final bookingsPage = results[11] as PaginatedResult<BookingModel>;
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            profile: profile,
            clearProfile: profile == null,
            documents: results[0] as List<PartnerDocumentModel>,
            skills: results[1] as List<PartnerSkillModel>,
            serviceAreas: results[2] as List<PartnerServiceAreaModel>,
            vehicleTypes: results[3] as List<VehicleTypeModel>,
            vehicles: results[4] as List<VehicleModel>,
            driverInvitations: results[5] as List<DriverInvitationModel>,
            affiliatedDrivers: results[6] as List<DriverAffiliationModel>,
            driverAssignments: results[7] as List<DriverAssignmentModel>,
            workerInvitations: results[8] as List<WorkerInvitationModel>,
            affiliatedWorkers: results[9] as List<WorkerAffiliationModel>,
            offers: results[10] as List<DispatchOfferModel>,
            bookings: bookingsPage.items,
            bookingsMeta: bookingsPage.meta,
            wallet: results[12] as PartnerWalletModel?,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            error: _extractErr(e),
          ),
        );
      }
    }
  }

  Future<void> refreshOffersAndBookings() async {
    final results = await Future.wait([
      _safeCall(_repo.listPartnerOffers, state.offers),
      _safeCall(
        () => _repo.listBookings(page: 1),
        PaginatedResult<BookingModel>(
          items: state.bookings,
          meta: state.bookingsMeta,
        ),
      ),
    ]);
    final page = results[1] as PaginatedResult<BookingModel>;
    if (!isClosed) {
      emit(
        state.copyWith(
          offers: results[0] as List<DispatchOfferModel>,
          bookings: page.items,
          bookingsMeta: page.meta,
        ),
      );
    }
  }

  Future<void> refreshWallet() async {
    final wallet = await _safeCall<PartnerWalletModel?>(_repo.getWallet, state.wallet);
    if (!isClosed && wallet != null) {
      emit(state.copyWith(wallet: wallet));
    }
  }

  void clear() => emit(const PartnerHubState());
}

// =============================================================================
// DRIVER HUB CUBIT
// =============================================================================

class DriverHubState extends Equatable {
  const DriverHubState({
    this.loading = false,
    this.error,
    this.profile,
    this.documents = const [],
    this.invitations = const [],
    this.affiliations = const [],
    this.assignments = const [],
  });

  final bool loading;
  final String? error;
  final DriverProfileModel? profile;
  final List<DriverDocumentModel> documents;
  final List<DriverInvitationModel> invitations;
  final List<DriverAffiliationModel> affiliations;
  final List<DriverAssignmentModel> assignments;

  DriverHubState copyWith({
    bool? loading,
    String? error,
    bool clearError = false,
    DriverProfileModel? profile,
    bool clearProfile = false,
    List<DriverDocumentModel>? documents,
    List<DriverInvitationModel>? invitations,
    List<DriverAffiliationModel>? affiliations,
    List<DriverAssignmentModel>? assignments,
  }) {
    return DriverHubState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      profile: clearProfile ? null : (profile ?? this.profile),
      documents: documents ?? this.documents,
      invitations: invitations ?? this.invitations,
      affiliations: affiliations ?? this.affiliations,
      assignments: assignments ?? this.assignments,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        profile,
        documents,
        invitations,
        affiliations,
        assignments,
      ];
}

class DriverHubCubit extends Cubit<DriverHubState> {
  DriverHubCubit(this._repo) : super(const DriverHubState());

  final DriverRepository _repo;

  Future<void> loadAll() async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final results = await Future.wait([
        _safeCall<DriverProfileModel?>(_repo.getOrCreateMe, null),
        _safeCall(_repo.listDocuments, const <DriverDocumentModel>[]),
        _safeCall(_repo.listInvitations, const <DriverInvitationModel>[]),
        _safeCall(_repo.listAffiliations, const <DriverAffiliationModel>[]),
        _safeCall(_repo.listAssignments, const <DriverAssignmentModel>[]),
      ]);
      final profile = results[0] as DriverProfileModel?;
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            profile: profile,
            clearProfile: profile == null,
            documents: results[1] as List<DriverDocumentModel>,
            invitations: results[2] as List<DriverInvitationModel>,
            affiliations: results[3] as List<DriverAffiliationModel>,
            assignments: results[4] as List<DriverAssignmentModel>,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            error: _extractErr(e),
          ),
        );
      }
    }
  }

  void clear() => emit(const DriverHubState());
}

// =============================================================================
// WORKER HUB CUBIT
// =============================================================================

class WorkerHubState extends Equatable {
  const WorkerHubState({
    this.loading = false,
    this.error,
    this.profile,
    this.statusSummary,
    this.documents = const [],
    this.skills = const [],
    this.invitations = const [],
    this.affiliations = const [],
    this.affiliationHistory = const [],
    this.availability,
    this.offers = const [],
    this.bookings = const [],
    this.bookingsMeta = const PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
  });

  final bool loading;
  final String? error;
  final WorkerProfileModel? profile;
  final WorkerStatusSummary? statusSummary;
  final List<WorkerDocumentModel> documents;
  final List<WorkerSkillModel> skills;
  final List<WorkerInvitationModel> invitations;
  final List<WorkerAffiliationModel> affiliations;
  final List<WorkerAffiliationModel> affiliationHistory;
  final WorkerAvailabilityModel? availability;
  final List<DispatchOfferModel> offers;
  final List<BookingModel> bookings;
  final PaginationMeta bookingsMeta;

  WorkerHubState copyWith({
    bool? loading,
    String? error,
    bool clearError = false,
    WorkerProfileModel? profile,
    bool clearProfile = false,
    WorkerStatusSummary? statusSummary,
    List<WorkerDocumentModel>? documents,
    List<WorkerSkillModel>? skills,
    List<WorkerInvitationModel>? invitations,
    List<WorkerAffiliationModel>? affiliations,
    List<WorkerAffiliationModel>? affiliationHistory,
    WorkerAvailabilityModel? availability,
    List<DispatchOfferModel>? offers,
    List<BookingModel>? bookings,
    PaginationMeta? bookingsMeta,
  }) {
    return WorkerHubState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      profile: clearProfile ? null : (profile ?? this.profile),
      statusSummary: statusSummary ?? this.statusSummary,
      documents: documents ?? this.documents,
      skills: skills ?? this.skills,
      invitations: invitations ?? this.invitations,
      affiliations: affiliations ?? this.affiliations,
      affiliationHistory: affiliationHistory ?? this.affiliationHistory,
      availability: availability ?? this.availability,
      offers: offers ?? this.offers,
      bookings: bookings ?? this.bookings,
      bookingsMeta: bookingsMeta ?? this.bookingsMeta,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        profile,
        statusSummary,
        documents,
        skills,
        invitations,
        affiliations,
        affiliationHistory,
        availability,
        offers,
        bookings,
        bookingsMeta,
      ];
}

class WorkerHubCubit extends Cubit<WorkerHubState> {
  WorkerHubCubit(this._repo) : super(const WorkerHubState());

  final WorkerRepository _repo;

  Future<void> loadAll() async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final results = await Future.wait([
        _safeCall<WorkerProfileModel?>(_repo.getOrCreateMe, null),
        _safeCall<WorkerStatusSummary?>(_repo.getStatusSummary, null),
        _safeCall(_repo.listDocuments, const <WorkerDocumentModel>[]),
        _safeCall(_repo.listSkills, const <WorkerSkillModel>[]),
        _safeCall(_repo.listInvitations, const <WorkerInvitationModel>[]),
        _safeCall(_repo.listAffiliations, const <WorkerAffiliationModel>[]),
        _safeCall(_repo.getAffiliationHistory, const <WorkerAffiliationModel>[]),
        _safeCall<WorkerAvailabilityModel?>(_repo.getAvailability, null),
        _safeCall(_repo.listWorkerOffers, const <DispatchOfferModel>[]),
        _safeCall(
          () => _repo.listBookings(page: 1),
          const PaginatedResult<BookingModel>(
            items: [],
            meta: PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
          ),
        ),
      ]);
      final profile = results[0] as WorkerProfileModel?;
      final bookingsPage = results[9] as PaginatedResult<BookingModel>;
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            profile: profile,
            clearProfile: profile == null,
            statusSummary: results[1] as WorkerStatusSummary?,
            documents: results[2] as List<WorkerDocumentModel>,
            skills: results[3] as List<WorkerSkillModel>,
            invitations: results[4] as List<WorkerInvitationModel>,
            affiliations: results[5] as List<WorkerAffiliationModel>,
            affiliationHistory: results[6] as List<WorkerAffiliationModel>,
            availability: results[7] as WorkerAvailabilityModel?,
            offers: results[8] as List<DispatchOfferModel>,
            bookings: bookingsPage.items,
            bookingsMeta: bookingsPage.meta,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            error: _extractErr(e),
          ),
        );
      }
    }
  }

  Future<void> refreshOffersAndBookings() async {
    final results = await Future.wait([
      _safeCall(_repo.listWorkerOffers, state.offers),
      _safeCall(
        () => _repo.listBookings(page: 1),
        PaginatedResult<BookingModel>(
          items: state.bookings,
          meta: state.bookingsMeta,
        ),
      ),
    ]);
    final page = results[1] as PaginatedResult<BookingModel>;
    if (!isClosed) {
      emit(
        state.copyWith(
          offers: results[0] as List<DispatchOfferModel>,
          bookings: page.items,
          bookingsMeta: page.meta,
        ),
      );
    }
  }

  void clear() => emit(const WorkerHubState());
}

// =============================================================================
// ADMIN GOVERNANCE CUBIT
// =============================================================================

class AdminGovernanceState extends Equatable {
  const AdminGovernanceState({
    this.loading = false,
    this.error,
    this.queueSummary,
    this.pendingPartners = const [],
    this.pendingVehicles = const [],
    this.pendingDrivers = const [],
    this.pendingWorkers = const [],
    this.workersDirectory = const [],
    this.bookings = const [],
    this.kycDocTypes = const [],
    this.kycRules = const [],
    this.permissions = const [],
  });

  final bool loading;
  final String? error;
  final VerificationQueueSummary? queueSummary;
  final List<PartnerProfileModel> pendingPartners;
  final List<Map<String, dynamic>> pendingVehicles;
  final List<Map<String, dynamic>> pendingDrivers;
  final List<Map<String, dynamic>> pendingWorkers;
  final List<Map<String, dynamic>> workersDirectory;
  final List<BookingModel> bookings;
  final List<KycDocumentTypeModel> kycDocTypes;
  final List<KycRequirementRuleModel> kycRules;
  final List<PermissionModel> permissions;

  AdminGovernanceState copyWith({
    bool? loading,
    String? error,
    bool clearError = false,
    VerificationQueueSummary? queueSummary,
    List<PartnerProfileModel>? pendingPartners,
    List<Map<String, dynamic>>? pendingVehicles,
    List<Map<String, dynamic>>? pendingDrivers,
    List<Map<String, dynamic>>? pendingWorkers,
    List<Map<String, dynamic>>? workersDirectory,
    List<BookingModel>? bookings,
    List<KycDocumentTypeModel>? kycDocTypes,
    List<KycRequirementRuleModel>? kycRules,
    List<PermissionModel>? permissions,
  }) {
    return AdminGovernanceState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      queueSummary: queueSummary ?? this.queueSummary,
      pendingPartners: pendingPartners ?? this.pendingPartners,
      pendingVehicles: pendingVehicles ?? this.pendingVehicles,
      pendingDrivers: pendingDrivers ?? this.pendingDrivers,
      pendingWorkers: pendingWorkers ?? this.pendingWorkers,
      workersDirectory: workersDirectory ?? this.workersDirectory,
      bookings: bookings ?? this.bookings,
      kycDocTypes: kycDocTypes ?? this.kycDocTypes,
      kycRules: kycRules ?? this.kycRules,
      permissions: permissions ?? this.permissions,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        queueSummary,
        pendingPartners,
        pendingVehicles,
        pendingDrivers,
        pendingWorkers,
        workersDirectory,
        bookings,
        kycDocTypes,
        kycRules,
        permissions,
      ];
}

class AdminGovernanceCubit extends Cubit<AdminGovernanceState> {
  AdminGovernanceCubit(this._repo) : super(const AdminGovernanceState());

  final AdminGovernanceRepository _repo;

  Future<void> loadAll() async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final results = await Future.wait([
        _safeCall<VerificationQueueSummary?>(_repo.getQueueSummary, null),
        _safeCall(_repo.listPendingPartners, const <PartnerProfileModel>[]),
        _safeCall(_repo.listPendingVehicles, const <Map<String, dynamic>>[]),
        _safeCall(_repo.listPendingDrivers, const <Map<String, dynamic>>[]),
        _safeCall(_repo.listPendingWorkers, const <Map<String, dynamic>>[]),
        _safeCall(() => _repo.listWorkers(limit: 50), const <Map<String, dynamic>>[]),
        _safeCall(
          () => _repo.listBookings(limit: 20),
          const PaginatedResult<BookingModel>(
            items: [],
            meta: PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
          ),
        ),
        _safeCall(_repo.listKycDocumentTypes, const <KycDocumentTypeModel>[]),
        _safeCall(_repo.listKycRules, const <KycRequirementRuleModel>[]),
        _safeCall(_repo.listPermissions, const <PermissionModel>[]),
      ]);

      final bookingsPage = results[6] as PaginatedResult<BookingModel>;
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            queueSummary: results[0] as VerificationQueueSummary?,
            pendingPartners: results[1] as List<PartnerProfileModel>,
            pendingVehicles: results[2] as List<Map<String, dynamic>>,
            pendingDrivers: results[3] as List<Map<String, dynamic>>,
            pendingWorkers: results[4] as List<Map<String, dynamic>>,
            workersDirectory: results[5] as List<Map<String, dynamic>>,
            bookings: bookingsPage.items,
            kycDocTypes: results[7] as List<KycDocumentTypeModel>,
            kycRules: results[8] as List<KycRequirementRuleModel>,
            permissions: results[9] as List<PermissionModel>,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            error: _extractErr(e),
          ),
        );
      }
    }
  }

  void clear() => emit(const AdminGovernanceState());
}
