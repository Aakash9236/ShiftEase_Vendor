import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'app/router.dart';
import 'features/admin_governance/data/admin_governance_repository.dart';
import 'features/driver/data/driver_repository.dart';
import 'features/partner/data/partner_repository.dart';
import 'features/shared/bloc/vendor_cubits.dart';
import 'features/shared/data/vendor_notifications_repository.dart';
import 'features/worker/data/worker_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VendorApp());
}

class VendorApp extends StatefulWidget {
  const VendorApp({
    super.key,
    this.useGoogleFonts = true,
    this.services,
    this.authBlocOverride,
  });

  final bool useGoogleFonts;
  final CoreServices? services;
  final AuthBloc? authBlocOverride;

  @override
  State<VendorApp> createState() => _VendorAppState();
}

class _VendorAppState extends State<VendorApp> {
  late final CoreServices _services;
  late final bool _ownsServices;
  late final AuthBloc _authBloc;
  late final bool _ownsAuthBloc;
  late final ThemeCubit _themeCubit;
  late final SocketCubit _socketCubit;
  late final VendorNavCubit _navCubit;

  late final PartnerRepository _partnerRepo;
  late final DriverRepository _driverRepo;
  late final WorkerRepository _workerRepo;
  late final AdminGovernanceRepository _adminRepo;
  late final VendorNotificationsRepository _notificationsRepo;

  late final VendorWorkspaceCubit _workspaceCubit;
  late final PartnerHubCubit _partnerCubit;
  late final DriverHubCubit _driverCubit;
  late final WorkerHubCubit _workerCubit;
  late final AdminGovernanceCubit _adminCubit;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _ownsServices = widget.services == null;
    _services = widget.services ?? CoreServices();
    _ownsAuthBloc = widget.authBlocOverride == null;
    _authBloc = widget.authBlocOverride ??
        AuthBloc(
          storage: _services.storage,
          authRepo: _services.authRepository,
          socketService: _services.socketService,
          sessionExpiredStream: _services.sessionExpiredStream,
        );
    _themeCubit = ThemeCubit(_services.storage);
    _socketCubit = SocketCubit(_services.socketService);
    _navCubit = VendorNavCubit();

    _partnerRepo = PartnerRepository(_services.apiClient);
    _driverRepo = DriverRepository(_services.apiClient);
    _workerRepo = WorkerRepository(_services.apiClient);
    _adminRepo = AdminGovernanceRepository(_services.apiClient);
    _notificationsRepo = VendorNotificationsRepository(_services.apiClient);

    _workspaceCubit = VendorWorkspaceCubit(
      authRepo: _services.authRepository,
      locationsRepo: _services.locationsRepository,
      notificationsRepo: _notificationsRepo,
    );
    _partnerCubit = PartnerHubCubit(_partnerRepo);
    _driverCubit = DriverHubCubit(_driverRepo);
    _workerCubit = WorkerHubCubit(_workerRepo);
    _adminCubit = AdminGovernanceCubit(_adminRepo);

    _router = createVendorRouter(_authBloc);
  }

  @override
  void dispose() {
    _router.dispose();
    _workspaceCubit.close();
    _partnerCubit.close();
    _driverCubit.close();
    _workerCubit.close();
    _adminCubit.close();
    _navCubit.close();
    _socketCubit.close();
    _themeCubit.close();
    if (_ownsAuthBloc) _authBloc.close();
    if (_ownsServices) _services.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoreServices>.value(value: _services),
        RepositoryProvider<PartnerRepository>.value(value: _partnerRepo),
        RepositoryProvider<DriverRepository>.value(value: _driverRepo),
        RepositoryProvider<WorkerRepository>.value(value: _workerRepo),
        RepositoryProvider<AdminGovernanceRepository>.value(value: _adminRepo),
        RepositoryProvider<VendorNotificationsRepository>.value(
          value: _notificationsRepo,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>.value(value: _authBloc),
          BlocProvider<ThemeCubit>.value(value: _themeCubit),
          BlocProvider<SocketCubit>.value(value: _socketCubit),
          BlocProvider<VendorNavCubit>.value(value: _navCubit),
          BlocProvider<VendorWorkspaceCubit>.value(value: _workspaceCubit),
          BlocProvider<PartnerHubCubit>.value(value: _partnerCubit),
          BlocProvider<DriverHubCubit>.value(value: _driverCubit),
          BlocProvider<WorkerHubCubit>.value(value: _workerCubit),
          BlocProvider<AdminGovernanceCubit>.value(value: _adminCubit),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: 'Service & Shift Operations',
              debugShowCheckedModeBanner: false,
              scaffoldMessengerKey: AppFeedback.messengerKey,
              theme: AppTheme.light(useGoogleFonts: widget.useGoogleFonts),
              darkTheme: AppTheme.dark(useGoogleFonts: widget.useGoogleFonts),
              themeMode: themeMode,
              routerConfig: _router,
            );
          },
        ),
      ),
    );
  }
}
