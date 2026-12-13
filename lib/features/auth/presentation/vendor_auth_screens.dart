import 'dart:async';

import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../driver/data/driver_repository.dart';
import '../../partner/data/partner_repository.dart';
import '../../shared/bloc/vendor_cubits.dart';
import '../../worker/data/worker_repository.dart';

class VendorSplashScreen extends StatefulWidget {
  const VendorSplashScreen({super.key});

  @override
  State<VendorSplashScreen> createState() => _VendorSplashScreenState();
}

class _VendorSplashScreenState extends State<VendorSplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<AuthBloc>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.primary),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Icon(
                    Icons.engineering_rounded,
                    size: 42,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Provider & Operations Hub',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Partner â€¢ Driver â€¢ Worker â€¢ Admin',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.88),
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xl),
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class VendorOnboardingScreen extends StatelessWidget {
  const VendorOnboardingScreen({super.key});

  static const _slides = [
    WelcomeSlideData(
      badgeLabel: 'Partner Hub',
      statPill: 'Real-Time Job Offers â€¢ Transparent Commission',
      statIcon: Icons.trending_up_rounded,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/bb/Electrician_at_the_Eletrotecnica_Bene_workshop%2C_Sao_Paulo.jpg/960px-Electrician_at_the_Eletrotecnica_Bene_workshop%2C_Sao_Paulo.jpg',
      fallbackIcon: Icons.business_center_rounded,
      title: 'Scale Your Service & Fleet Business',
      subtitle:
          'Receive verified service, shifting, and vehicle rental jobs with clear payouts and complete operational visibility.',
      features: [
        WelcomeFeatureItem(
          icon: Icons.notifications_active_outlined,
          title: 'Instant Dispatch Queue',
          subtitle: 'Inspect scheduled time, route & fare before accepting offers',
          accentColor: Color(0xFF2563EB),
        ),
        WelcomeFeatureItem(
          icon: Icons.verified_user_outlined,
          title: 'Guided Digital KYC',
          subtitle: 'Upload documents & trade skills securely inside the portal',
          accentColor: Color(0xFF22C55E),
        ),
        WelcomeFeatureItem(
          icon: Icons.groups_rounded,
          title: 'Manage Crew & Fleet',
          subtitle: 'Invite drivers & technicians and add commercial vehicles',
          accentColor: Color(0xFF14B8A6),
        ),
      ],
    ),
    WelcomeSlideData(
      badgeLabel: 'Dispatch & Crew',
      statPill: 'Non-Exclusive Affiliations â€¢ Live GPS Telemetry',
      statIcon: Icons.route_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1790967694802-4d1ddba2c3a8?auto=format&fit=crop&w=960&q=80',
      fallbackIcon: Icons.local_shipping_rounded,
      title: 'Seamless Driver & Worker Execution',
      subtitle:
          'Go online anytime, run shift milestones, or partner across multiple agencies without exclusive lock-in.',
      features: [
        WelcomeFeatureItem(
          icon: Icons.handshake_outlined,
          title: 'Multi-Partner Affiliations',
          subtitle: 'Accept or decline partner invitations using verified OTP consent',
          accentColor: Color(0xFF14B8A6),
        ),
        WelcomeFeatureItem(
          icon: Icons.gps_fixed_rounded,
          title: 'Live Shift & Telemetry Sync',
          subtitle: 'Broadcast live status from En Route to Completed seamlessly',
          accentColor: Color(0xFF0EA5E9),
        ),
        WelcomeFeatureItem(
          icon: Icons.swap_horiz_rounded,
          title: 'Instant Role Switcher',
          subtitle: 'Operate across Partner, Driver, Worker & Admin modes cleanly',
          accentColor: Color(0xFF2563EB),
        ),
      ],
    ),
    WelcomeSlideData(
      badgeLabel: 'Wallet & Governance',
      statPill: 'Clear Ledger â€¢ Fast Settlement Requests',
      statIcon: Icons.account_balance_wallet_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1620455800201-7f00aeef12ed?auto=format&fit=crop&w=960&q=80',
      fallbackIcon: Icons.payments_rounded,
      title: 'Track Earnings & Audited Compliance',
      subtitle:
          'View available balance, locked settlement amounts, ledger history, and transparent administrative governance.',
      features: [
        WelcomeFeatureItem(
          icon: Icons.currency_rupee_rounded,
          title: 'Real-Time Wallet Ledger',
          subtitle: 'Track net payouts, withdrawn totals & transaction history',
          accentColor: Color(0xFF22C55E),
        ),
        WelcomeFeatureItem(
          icon: Icons.admin_panel_settings_outlined,
          title: 'Immutable Audit Trail',
          subtitle: 'Every KYC review, approval, and affiliation stays traceable',
          accentColor: Color(0xFF2563EB),
        ),
        WelcomeFeatureItem(
          icon: Icons.support_agent_rounded,
          title: 'All Operations in One Place',
          subtitle: 'Built for speed in the field across phones and tablets',
          accentColor: Color(0xFFF59E0B),
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return WelcomeShowcaseView(
      slides: _slides,
      finalCtaLabel: 'Enter Portal',
      onFinish: () => context.go('/login'),
    );
  }
}

class VendorLoginScreen extends StatefulWidget {
  const VendorLoginScreen({super.key});

  @override
  State<VendorLoginScreen> createState() => _VendorLoginScreenState();
}

class _VendorLoginScreenState extends State<VendorLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mobileCtrl = TextEditingController();
  final _tokenLookupCtrl = TextEditingController();
  bool _loading = false;
  bool _lookingUp = false;

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _tokenLookupCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!(_formKey.currentState?.validate() ?? false) || _loading) return;
    setState(() => _loading = true);
    try {
      final res =
          await context.read<CoreServices>().authRepository.requestOtp(_mobileCtrl.text);
      if (!mounted) return;
      context.push(
        '/otp',
        extra: {'mobileNumber': res.mobileNumber, 'devMockOtp': res.devMockOtp},
      );
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _lookupInvite({bool isDriver = false}) async {
    final token = _tokenLookupCtrl.text.trim();
    if (token.length < 16 || _lookingUp) {
      AppFeedback.showInfo(context, 'Enter a valid invitation token (16+ characters).');
      return;
    }
    setState(() => _lookingUp = true);
    try {
      if (isDriver) {
        final inv =
            await context.read<DriverRepository>().getPublicInvitation(token);
        if (!mounted) return;
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Driver Invitation Found'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Partner: ${inv.partnerBusinessName ?? inv.partnerName ?? inv.partnerId}'),
                Text('Mobile: ${inv.invitedMobile}'),
                Text('Status: ${inv.invitationStatus}'),
                const SizedBox(height: 8),
                const Text('Sign in using the invited mobile number to accept or decline.'),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
            ],
          ),
        );
      } else {
        final inv = await context.read<WorkerRepository>().lookupInvitationByToken(token);
        if (!mounted) return;
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Worker Invitation Found'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Partner: ${inv.partnerBusinessName ?? inv.partnerId}'),
                Text('Mobile: ${inv.invitedMobile}'),
                Text('Status: ${inv.invitationStatus}'),
                if (inv.proposedRole != null) Text('Proposed Role: ${inv.proposedRole}'),
                const SizedBox(height: 8),
                const Text('Sign in using the invited mobile number to accept or decline.'),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _lookingUp = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/onboarding'),
        ),
        title: const Text('Provider Sign In'),
        actions: [
          IconButton(
            tooltip: 'Backend Server Settings',
            icon: const Icon(Icons.settings_ethernet_rounded),
            onPressed: () => ServerConfigSheet.show(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 420),
                    curve: Curves.easeOutCubic,
                    builder: (ctx, t, child) => Opacity(
                      opacity: t,
                      child: Transform.translate(
                        offset: Offset(0, (1 - t) * 12),
                        child: child,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        gradient: AppGradients.primary,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                        boxShadow: [
                          BoxShadow(
                            color: c.primary.withValues(alpha: 0.2),
                            blurRadius: 22,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.work_outline_rounded,
                                  size: 26,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                                ),
                                child: const Text(
                                  'Operations Console',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            'Partner & Crew Portal',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Sign in to manage services, fleet vehicles, driver shifts, or worker assignments.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Registered Mobile Sign In',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Works for Partner, Driver, Worker, and Admin accounts.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          AppTextField(
                            controller: _mobileCtrl,
                            label: 'Registered Mobile Number',
                            hint: '9876543210',
                            prefixText: '+91 ',
                            prefixIcon: Icons.call_outlined,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            validator: (v) => AppValidators.mobileNumber(v),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppButton(
                            label: 'Send OTP',
                            icon: Icons.arrow_forward_rounded,
                            isLoading: _loading,
                            onPressed: _sendOtp,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.qr_code_2_rounded, size: 18, color: c.secondary),
                            const SizedBox(width: 6),
                            Text(
                              'Have an invitation token?',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        AppTextField(
                          controller: _tokenLookupCtrl,
                          label: 'Invitation Token',
                          hint: 'Paste token...',
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Wrap(
                          spacing: AppSpacing.xs,
                          children: [
                            AppButton(
                              label: 'Check Worker Token',
                              variant: AppButtonVariant.secondary,
                              expand: false,
                              height: 38,
                              isLoading: _lookingUp,
                              onPressed: () => _lookupInvite(isDriver: false),
                            ),
                            AppButton(
                              label: 'Check Driver Token',
                              variant: AppButtonVariant.outline,
                              expand: false,
                              height: 38,
                              isLoading: _lookingUp,
                              onPressed: () => _lookupInvite(isDriver: true),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VendorOtpScreen extends StatefulWidget {
  const VendorOtpScreen({
    super.key,
    required this.mobileNumber,
    this.devMockOtp,
  });

  final String mobileNumber;
  final String? devMockOtp;

  @override
  State<VendorOtpScreen> createState() => _VendorOtpScreenState();
}

class _VendorOtpScreenState extends State<VendorOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpCtrl = TextEditingController();
  bool _verifying = false;
  int _cooldown = 60;
  Timer? _timer;
  String? _latestDevOtp;

  @override
  void initState() {
    super.initState();
    _latestDevOtp = widget.devMockOtp;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _cooldown = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
      } else if (_cooldown <= 0) {
        t.cancel();
      } else {
        setState(() => _cooldown--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (!(_formKey.currentState?.validate() ?? false) || _verifying) return;
    setState(() => _verifying = true);
    try {
      await context.read<AuthBloc>().verifyOtp(
            mobileNumber: widget.mobileNumber,
            otp: _otpCtrl.text,
            preferredRoles: const ['PARTNER', 'DRIVER', 'WORKER', 'ADMIN', 'SUPER_ADMIN'],
          );
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          onPressed: () => context.canPop() ? context.pop() : context.go('/login'),
        ),
        title: const Text('Verify OTP'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: AppGradients.primary,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                        boxShadow: AppSpacing.softShadow(context),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Enter Code', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Sent to ${widget.mobileNumber}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        TextButton(
                          onPressed: _verifying ? null : () => context.pop(),
                          child: const Text('Change'),
                        ),
                      ],
                    ),
                    if (_latestDevOtp != null && _latestDevOtp!.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppCard(
                        backgroundColor: c.primary.withValues(alpha: 0.08),
                        borderColor: c.primary.withValues(alpha: 0.28),
                        onTap: () => _otpCtrl.text = _latestDevOtp!,
                        child: Row(
                          children: [
                            Icon(Icons.developer_mode, size: 18, color: c.primary),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                'Dev OTP: $_latestDevOtp (Tap to autofill)',
                                style: TextStyle(
                                  color: c.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Icon(Icons.touch_app_rounded, size: 16, color: c.primary),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    AppCard(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '6-Digit Security Code',
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: c.textSecondary,
                                ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          OtpCodeBoxes(
                            controller: _otpCtrl,
                            validator: AppValidators.otp,
                            onCompleted: (_) {
                              if (!_verifying) _verify();
                            },
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppButton(
                            label: 'Verify & Enter Portal',
                            icon: Icons.login_rounded,
                            isLoading: _verifying,
                            onPressed: _verify,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Center(
                      child: TextButton.icon(
                        onPressed: _cooldown > 0
                            ? null
                            : () async {
                                try {
                                  final res = await context
                                      .read<CoreServices>()
                                      .authRepository
                                      .requestOtp(widget.mobileNumber);
                                  if (mounted) {
                                    setState(() => _latestDevOtp = res.devMockOtp);
                                    _startTimer();
                                  }
                                } catch (e) {
                                  if (context.mounted) AppFeedback.showError(context, e);
                                }
                              },
                        icon: Icon(
                          Icons.refresh_rounded,
                          size: 16,
                          color: _cooldown > 0 ? c.disabled : c.primary,
                        ),
                        label: Text(
                          _cooldown > 0 ? 'Resend in ${_cooldown}s' : 'Resend OTP',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown when user is in CUSTOMER context or wants to enroll as a Partner or Driver.
class VendorRoleOnboardingWidget extends StatefulWidget {
  const VendorRoleOnboardingWidget({super.key});

  @override
  State<VendorRoleOnboardingWidget> createState() =>
      _VendorRoleOnboardingWidgetState();
}

class _VendorRoleOnboardingWidgetState extends State<VendorRoleOnboardingWidget> {
  final _formKey = GlobalKey<FormState>();
  final _legalNameCtrl = TextEditingController();
  final _bizNameCtrl = TextEditingController();
  final _expCtrl = TextEditingController(text: '2');
  String _profileType = 'INDIVIDUAL';
  bool _submittingPartner = false;
  bool _enrollingDriver = false;
  bool _enrollingWorker = false;

  @override
  void dispose() {
    _legalNameCtrl.dispose();
    _bizNameCtrl.dispose();
    _expCtrl.dispose();
    super.dispose();
  }

  Future<void> _onboardAsPartner() async {
    if (!(_formKey.currentState?.validate() ?? false) || _submittingPartner) return;
    setState(() => _submittingPartner = true);
    try {
      final partnerRepo = context.read<PartnerRepository>();
      final authBloc = context.read<AuthBloc>();
      final partnerCubit = context.read<PartnerHubCubit>();
      final workspaceCubit = context.read<VendorWorkspaceCubit>();
      await partnerRepo.onboardPartner(
        profileType: _profileType,
        legalName: _legalNameCtrl.text,
        businessName: _bizNameCtrl.text,
        experienceYears: int.tryParse(_expCtrl.text.trim()) ?? 0,
      );
      await authBloc.switchRole('PARTNER');
      await partnerCubit.loadAll();
      await workspaceCubit.loadAll(userId: authBloc.state.user?.id);
      if (mounted) AppFeedback.showSuccess(context, 'Partner application created!');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _submittingPartner = false);
    }
  }

  Future<void> _enrollAsDriver() async {
    if (_enrollingDriver) return;
    setState(() => _enrollingDriver = true);
    try {
      final driverRepo = context.read<DriverRepository>();
      final authBloc = context.read<AuthBloc>();
      final driverCubit = context.read<DriverHubCubit>();
      final workspaceCubit = context.read<VendorWorkspaceCubit>();
      await driverRepo.getOrCreateMe();
      await authBloc.switchRole('DRIVER');
      await driverCubit.loadAll();
      await workspaceCubit.loadAll(userId: authBloc.state.user?.id);
      if (mounted) AppFeedback.showSuccess(context, 'Driver onboarding started!');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _enrollingDriver = false);
    }
  }

  Future<void> _enrollAsWorker() async {
    if (_enrollingWorker) return;
    setState(() => _enrollingWorker = true);
    try {
      final workerRepo = context.read<WorkerRepository>();
      final authBloc = context.read<AuthBloc>();
      final workerCubit = context.read<WorkerHubCubit>();
      final workspaceCubit = context.read<VendorWorkspaceCubit>();
      await workerRepo.getOrCreateMe();
      await authBloc.switchRole('WORKER');
      await workerCubit.loadAll();
      await workspaceCubit.loadAll(userId: authBloc.state.user?.id);
      if (mounted) AppFeedback.showSuccess(context, 'Worker onboarding started!');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _enrollingWorker = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppCard(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: context.colors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Icon(Icons.storefront_rounded, color: context.colors.primary),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Apply as Service Partner',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                const Text('Create an Individual or Business Partner profile to offer services, manage fleet vehicles, and earn into your wallet.'),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _profileType,
                  decoration: const InputDecoration(labelText: 'Account Type'),
                  items: const [
                    DropdownMenuItem(value: 'INDIVIDUAL', child: Text('Individual Professional')),
                    DropdownMenuItem(value: 'BUSINESS', child: Text('Registered Business / Agency')),
                  ],
                  onChanged: (v) => setState(() => _profileType = v ?? 'INDIVIDUAL'),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _legalNameCtrl,
                  label: 'Legal Full Name',
                  validator: (v) =>
                      AppValidators.requiredText(v, label: 'Legal name', minLength: 2, maxLength: 100),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(controller: _bizNameCtrl, label: 'Business / Display Name (Optional)'),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _expCtrl,
                  label: 'Years of Experience',
                  keyboardType: TextInputType.number,
                  validator: (v) => AppValidators.nonNegativeInt(v, label: 'Experience', max: 60),
                ),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: 'Submit Partner Application',
                  isLoading: _submittingPartner,
                  onPressed: _onboardAsPartner,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: context.colors.secondary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(Icons.local_shipping_outlined, color: context.colors.secondary),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Onboard as Fleet Driver',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text('Start driver KYC onboarding directly to drive verified partner vehicles and manage shift assignments.'),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: 'Start Driver Onboarding',
                icon: Icons.directions_car_outlined,
                variant: AppButtonVariant.secondary,
                isLoading: _enrollingDriver,
                onPressed: _enrollAsDriver,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: context.colors.accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(Icons.engineering_outlined, color: context.colors.accent),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Work as Service Specialist',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text('Join as an independent electrician, plumber, cleaner or technician and accept bookings or partner invitations.'),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: 'Start Worker Onboarding',
                icon: Icons.handyman_outlined,
                variant: AppButtonVariant.secondary,
                isLoading: _enrollingWorker,
                onPressed: _enrollAsWorker,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
