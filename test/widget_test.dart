import 'dart:convert';
import 'dart:typed_data';

import 'package:vendor_app/core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendor_app/features/admin_governance/data/admin_governance_repository.dart';
import 'package:vendor_app/features/auth/presentation/vendor_auth_screens.dart';
import 'package:vendor_app/features/driver/data/driver_repository.dart';
import 'package:vendor_app/features/partner/data/partner_repository.dart';
import 'package:vendor_app/features/partner/presentation/partner_dashboard_tab.dart';
import 'package:vendor_app/features/shared/bloc/vendor_cubits.dart';
import 'package:vendor_app/features/worker/data/worker_repository.dart';
import 'package:vendor_app/main.dart';

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.handler);
  final Future<ResponseBody> Function(RequestOptions) handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      handler(options);
}

ResponseBody _json(Map<String, dynamic> body, [int status = 200]) =>
    ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {Headers.contentTypeHeader: ['application/json']},
    );

CoreServices _stubCoreServices() {
  final storage = MemoryTokenStorage();
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
  dio.httpClientAdapter = _StubAdapter((_) async => _json(
        {'success': false, 'message': 'Mock check', 'data': null},
        400,
      ));
  return CoreServices(
    storage: storage,
    apiClient: ApiClient(tokenStorage: storage, dio: dio),
  );
}

void main() {
  AppTheme.configureTestFonts();
  AppEnv.setRuntimeHost('http://127.0.0.1:5000');

  testWidgets('VendorApp navigates 3 welcome screens to Login with validation',
      (tester) async {
    final services = _stubCoreServices();
    await tester.pumpWidget(
      VendorApp(useGoogleFonts: false, services: services),
    );

    await tester.pumpAndSettle();
    expect(find.text('Step 1 of 3'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 2 of 3'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 3 of 3'), findsOneWidget);

    await tester.tap(find.text('Enter Portal'));
    await tester.pumpAndSettle();
    expect(find.text('Partner & Crew Portal'), findsOneWidget);
    expect(find.byType(AppBackButton), findsOneWidget);

    await tester.tap(find.text('Send OTP'));
    await tester.pump();
    expect(find.text('Enter your mobile number'), findsOneWidget);

    services.dispose();
  });

  testWidgets('VendorOtpScreen renders 6 boxes, AppBackButton, and Dev OTP autofill',
      (tester) async {
    final services = _stubCoreServices();
    final authBloc = AuthBloc(
      storage: services.storage,
      authRepo: services.authRepository,
      socketService: services.socketService,
    );

    await tester.pumpWidget(
      RepositoryProvider<CoreServices>.value(
        value: services,
        child: BlocProvider<AuthBloc>.value(
          value: authBloc,
          child: MaterialApp(
            theme: AppTheme.light(useGoogleFonts: false),
            home: const VendorOtpScreen(
              mobileNumber: '+919876543210',
              devMockOtp: '246810',
            ),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 650));
    expect(find.byType(OtpCodeBoxes), findsOneWidget);
    expect(find.byType(AppBackButton), findsOneWidget);

    await tester.tap(find.textContaining('Dev OTP: 246810'));
    await tester.pump(const Duration(milliseconds: 100));
    for (final digit in ['2', '4', '6', '8', '1', '0']) {
      expect(find.text(digit), findsOneWidget);
    }

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() => authBloc.close());
    services.dispose();
  });

  testWidgets('PartnerDashboardTab renders approved partner controls and dispatch offer',
      (tester) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((options) async {
      if (options.path.endsWith('/partners/profile')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'id': '2',
            'userId': '5',
            'legalName': 'Aakash Movers Pvt Ltd',
            'businessName': 'Aakash Logistics',
            'approvalStatus': 'APPROVED',
            'documentsCount': 2,
            'skillsCount': 3,
          },
        });
      }
      if (options.path.endsWith(ApiPaths.partnerOffers)) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': [
            {
              'assignmentId': '88',
              'bookingId': '55',
              'bookingNumber': 'BK-20261212-OFFER1',
              'bookingType': 'HOME_SHIFTING',
              'scheduledAt': '2026-12-13T10:00:00.000Z',
              'assignmentStatus': 'OFFERED',
              'totalFare': 2450,
              'assignedAt': '2026-12-12T10:00:00.000Z',
            },
          ],
        });
      }
      if (options.path.endsWith('/payments/wallet')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'id': '1',
            'partnerId': '2',
            'availableBalance': 8500,
            'lockedBalance': 0,
            'totalEarned': 10000,
            'totalWithdrawn': 1500,
            'currency': 'INR',
            'transactions': [],
          },
        });
      }
      return _json({
        'success': true,
        'message': 'OK',
        'data': [],
        'meta': {'total': 0, 'page': 1, 'limit': 20, 'totalPages': 1},
      });
    });

    final storage = MemoryTokenStorage();
    final client = ApiClient(tokenStorage: storage, dio: dio);
    final services = CoreServices(storage: storage, apiClient: client);
    final partnerRepo = PartnerRepository(client);
    final partnerCubit = PartnerHubCubit(partnerRepo);

    await tester.runAsync(() => partnerCubit.loadAll());

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<CoreServices>.value(value: services),
          RepositoryProvider<PartnerRepository>.value(value: partnerRepo),
        ],
        child: BlocProvider<PartnerHubCubit>.value(
          value: partnerCubit,
          child: MaterialApp(
            theme: AppTheme.light(useGoogleFonts: false),
            home: const Scaffold(body: PartnerDashboardTab()),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 650));
    expect(find.text('Aakash Logistics'), findsOneWidget);
    expect(find.text('Duty Availability'), findsOneWidget);
    expect(find.textContaining('BK-20261212-OFFER1'), findsOneWidget);
    expect(find.text('Accept Job'), findsOneWidget);

    await partnerCubit.close();
    services.dispose();
  });

  test('Vendor repositories decode Partner Wallet, Driver, Worker, and Admin Queue payloads',
      () async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api/v1'));
    dio.httpClientAdapter = _StubAdapter((options) async {
      if (options.path.endsWith('/payments/wallet')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'id': '1',
            'partnerId': '2',
            'availableBalance': 8500,
            'lockedBalance': 0,
            'totalEarned': 10000,
            'totalWithdrawn': 1500,
            'currency': 'INR',
            'transactions': [],
          },
        });
      }
      if (options.path.endsWith('/drivers/me')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'id': '11',
            'userId': '101',
            'firstName': 'Raju',
            'licenceClasses': ['LMV'],
            'submissionStatus': 'SUBMITTED',
            'approvalStatus': 'PENDING',
          },
        });
      }
      if (options.path.endsWith('/workers/me')) {
        return _json({
          'success': true,
          'message': 'OK',
          'data': {
            'id': '22',
            'userId': '102',
            'firstName': 'Suresh',
            'workerType': 'TECHNICIAN',
            'submissionStatus': 'APPROVED',
            'approvalStatus': 'APPROVED',
          },
        });
      }
      return _json({
        'success': true,
        'message': 'OK',
        'data': {
          'pendingPartners': 1,
          'pendingVehicles': 2,
          'pendingDrivers': 3,
          'pendingWorkers': 4,
          'totalPending': 10,
        },
      });
    });

    final client = ApiClient(tokenStorage: MemoryTokenStorage(), dio: dio);
    final wallet = await PartnerRepository(client).getWallet();
    final driver = await DriverRepository(client).getOrCreateMe();
    final worker = await WorkerRepository(client).getOrCreateMe();
    final queues = await AdminGovernanceRepository(client).getQueueSummary();

    expect(wallet.availableBalance, 8500);
    expect(driver.licenceClasses, ['LMV']);
    expect(worker.workerType, 'TECHNICIAN');
    expect(queues.totalPending, 10);
  });
}
