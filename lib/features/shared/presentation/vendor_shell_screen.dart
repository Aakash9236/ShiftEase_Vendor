import 'dart:async';

import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../admin_governance/presentation/admin_mode_view.dart';
import '../../auth/presentation/vendor_auth_screens.dart';
import '../../driver/presentation/driver_mode_view.dart';
import '../../partner/presentation/partner_dashboard_tab.dart';
import '../../partner/presentation/partner_profile_kyc_tab.dart';
import '../../partner/presentation/partner_team_wallet_tab.dart';
import '../../worker/presentation/worker_mode_view.dart';
import '../bloc/vendor_cubits.dart';

class VendorShellScreen extends StatefulWidget {
  const VendorShellScreen({super.key});

  @override
  State<VendorShellScreen> createState() => _VendorShellScreenState();
}

class _VendorShellScreenState extends State<VendorShellScreen> {
  String? _lastLoadedRole;
  StreamSubscription<SocketDispatchOfferEvent>? _offerSub;
  StreamSubscription<SocketBookingStatusEvent>? _statusSub;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      final socket = context.read<CoreServices>().socketService;
      socket.connect();
      _offerSub = socket.dispatchOfferStream.listen((evt) {
        if (!mounted) return;
        _refreshActiveWorkspace();
        AppFeedback.showInfo(
          context,
          'New dispatch offer: ${evt.bookingNumber.isNotEmpty ? evt.bookingNumber : evt.bookingId}',
        );
      });
      _statusSub = socket.bookingStatusStream.listen((_) {
        if (!mounted) return;
        _refreshActiveWorkspace();
      });
      _loadForCurrentRole(forceShared: true);
    });
  }

  @override
  void dispose() {
    _offerSub?.cancel();
    _statusSub?.cancel();
    super.dispose();
  }

  void _refreshActiveWorkspace() {
    if (!mounted) return;
    final auth = context.read<AuthBloc>().state;
    final role = auth.activeRole ?? 'CUSTOMER';
    context.read<VendorWorkspaceCubit>().loadAll(userId: auth.user?.id);
    if (role == 'PARTNER') {
      context.read<PartnerHubCubit>().refreshOffersAndBookings();
    } else if (role == 'DRIVER') {
      context.read<DriverHubCubit>().loadAll();
    } else if (role == 'WORKER') {
      context.read<WorkerHubCubit>().refreshOffersAndBookings();
    }
  }

  void _loadForCurrentRole({bool forceShared = false}) {
    if (!mounted) return;
    final auth = context.read<AuthBloc>().state;
    final role = auth.activeRole ?? 'CUSTOMER';
    if (forceShared) {
      context.read<VendorWorkspaceCubit>().loadAll(userId: auth.user?.id);
    }
    if (_lastLoadedRole == role && !forceShared) return;
    _lastLoadedRole = role;

    if (role == 'PARTNER') {
      context.read<PartnerHubCubit>().loadAll();
    } else if (role == 'DRIVER') {
      context.read<DriverHubCubit>().loadAll();
    } else if (role == 'WORKER') {
      context.read<WorkerHubCubit>().loadAll();
    } else if (role == 'ADMIN' || role == 'SUPER_ADMIN') {
      context.read<AdminGovernanceCubit>().loadAll();
    }
  }

  Future<void> _switchRole(String role) async {
    try {
      await context.read<AuthBloc>().switchRole(role);
      if (!mounted) return;
      context.read<VendorNavCubit>().reset();
      _loadForCurrentRole(forceShared: true);
      AppFeedback.showSuccess(context, 'Switched workspace to $role');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  String _titleForRole(String role, int tabIndex) {
    if (role == 'PARTNER') {
      switch (tabIndex) {
        case 0:
          return 'Partner Command';
        case 1:
          return 'Business & Fleet KYC';
        case 2:
          return 'Team & Wallet';
        case 3:
          return 'Partner Account';
      }
    }
    if (role == 'DRIVER') {
      switch (tabIndex) {
        case 0:
          return 'Driver Operations';
        case 1:
          return 'Notifications';
        case 2:
          return 'Driver Account';
      }
    }
    if (role == 'WORKER') {
      switch (tabIndex) {
        case 0:
          return 'Specialist Operations';
        case 1:
          return 'Notifications';
        case 2:
          return 'Worker Account';
      }
    }
    if (role == 'ADMIN' || role == 'SUPER_ADMIN') {
      switch (tabIndex) {
        case 0:
          return 'Admin Governance';
        case 1:
          return 'Notifications';
        case 2:
          return 'Admin Account';
      }
    }
    return 'Provider Onboarding';
  }

  IconData _iconForRole(String role) {
    switch (role) {
      case 'PARTNER':
        return Icons.storefront_rounded;
      case 'DRIVER':
        return Icons.local_shipping_outlined;
      case 'WORKER':
        return Icons.engineering_outlined;
      case 'ADMIN':
      case 'SUPER_ADMIN':
        return Icons.admin_panel_settings_outlined;
      default:
        return Icons.badge_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final auth = context.watch<AuthBloc>().state;
    final socketState = context.watch<SocketCubit>().state;
    final workspace = context.watch<VendorWorkspaceCubit>().state;
    final partnerState = context.watch<PartnerHubCubit>().state;
    final tabIndex = context.watch<VendorNavCubit>().state;
    final activeRole = auth.activeRole ?? 'CUSTOMER';
    final isTablet = AppSpacing.isTablet(context);

    final rolesList = <String>{
      ...workspace.roles
          .where((r) => r.status != 'INACTIVE' && r.status != 'REVOKED')
          .map((r) => r.roleName),
      if (auth.activeRole != null) auth.activeRole!,
    }.toList();

    final isPartner = activeRole == 'PARTNER';
    final isDriver = activeRole == 'DRIVER';
    final isWorker = activeRole == 'WORKER';
    final isAdmin = activeRole == 'ADMIN' || activeRole == 'SUPER_ADMIN';

    late final List<Widget> pages;
    late final List<AppBottomNavItem> navItems;

    if (isPartner) {
      final hasPartnerProfile = partnerState.profile != null || partnerState.loading;
      pages = [
        hasPartnerProfile
            ? const PartnerDashboardTab()
            : const VendorRoleOnboardingWidget(),
        const PartnerProfileKycTab(),
        const PartnerTeamWalletTab(),
        const _VendorAccountTab(),
      ];
      navItems = const [
        AppBottomNavItem(
          icon: Icons.dashboard_outlined,
          selectedIcon: Icons.dashboard_rounded,
          label: 'Overview',
        ),
        AppBottomNavItem(
          icon: Icons.business_center_outlined,
          selectedIcon: Icons.business_center_rounded,
          label: 'Fleet & KYC',
        ),
        AppBottomNavItem(
          icon: Icons.groups_outlined,
          selectedIcon: Icons.groups_rounded,
          label: 'Team & Pay',
        ),
        AppBottomNavItem(
          icon: Icons.person_outline_rounded,
          selectedIcon: Icons.person_rounded,
          label: 'Account',
        ),
      ];
    } else if (isDriver || isWorker || isAdmin) {
      pages = [
        if (isDriver)
          const DriverModeView()
        else if (isWorker)
          const WorkerModeView()
        else
          const AdminModeView(),
        const VendorNotificationsTab(),
        const _VendorAccountTab(),
      ];
      navItems = [
        AppBottomNavItem(
          icon: _iconForRole(activeRole),
          selectedIcon: _iconForRole(activeRole),
          label: isAdmin
              ? 'Queue'
              : (isDriver ? 'Drive' : 'Jobs'),
        ),
        AppBottomNavItem(
          icon: Icons.notifications_outlined,
          selectedIcon: Icons.notifications_rounded,
          label: 'Updates',
          badgeCount: workspace.unreadCount,
        ),
        const AppBottomNavItem(
          icon: Icons.person_outline_rounded,
          selectedIcon: Icons.person_rounded,
          label: 'Account',
        ),
      ];
    } else {
      pages = const [
        VendorRoleOnboardingWidget(),
        _VendorAccountTab(),
      ];
      navItems = const [
        AppBottomNavItem(
          icon: Icons.how_to_reg_outlined,
          selectedIcon: Icons.how_to_reg_rounded,
          label: 'Onboard',
        ),
        AppBottomNavItem(
          icon: Icons.person_outline_rounded,
          selectedIcon: Icons.person_rounded,
          label: 'Account',
        ),
      ];
    }

    final safeIndex = tabIndex.clamp(0, pages.length - 1);

    final body = Column(
      children: [
        OfflineBanner(
          visible: socketState == RealtimeConnectionState.reconnecting,
          message: 'Reconnecting live dispatch stream...',
        ),
        Expanded(
          child: IndexedStack(
            index: safeIndex,
            children: pages,
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: safeIndex > 0
            ? AppBackButton(
                onPressed: () => context.read<VendorNavCubit>().selectTab(0),
              )
            : Padding(
                padding: const EdgeInsets.only(left: AppSpacing.md),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: AppGradients.primary,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      _iconForRole(activeRole),
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_titleForRole(activeRole, safeIndex)),
            Text(
              'Workspace: $activeRole',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: c.textSecondary,
                  ),
            ),
          ],
        ),
        actions: [
          if (rolesList.length > 1)
            PopupMenuButton<String>(
              tooltip: 'Switch Active Role',
              initialValue: activeRole,
              onSelected: _switchRole,
              icon: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: c.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  border: Border.all(color: c.primary.withValues(alpha: 0.25)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.swap_horiz_rounded, size: 16, color: c.primary),
                    const SizedBox(width: 4),
                    Text(
                      activeRole,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: c.primary,
                      ),
                    ),
                  ],
                ),
              ),
              itemBuilder: (_) => rolesList
                  .map(
                    (r) => PopupMenuItem<String>(
                      value: r,
                      child: Row(
                        children: [
                          Icon(
                            _iconForRole(r),
                            size: 18,
                            color: r == activeRole ? c.primary : c.icon,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(r)),
                          if (r == activeRole)
                            Icon(Icons.check_circle_rounded,
                                size: 16, color: c.primary),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              isLabelVisible: workspace.unreadCount > 0,
              label: Text('${workspace.unreadCount}'),
              child: Icon(Icons.notifications_outlined, color: c.icon),
            ),
          ),
          IconButton(
            tooltip: 'Backend Server Settings',
            icon: Icon(Icons.settings_ethernet_rounded, color: c.icon),
            onPressed: () => ServerConfigSheet.show(context),
          ),
        ],
      ),
      body: isTablet
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: safeIndex,
                  onDestinationSelected: (i) =>
                      context.read<VendorNavCubit>().selectTab(i),
                  labelType: NavigationRailLabelType.all,
                  destinations: navItems
                      .map(
                        (item) => NavigationRailDestination(
                          icon: item.badgeCount > 0
                              ? Badge(
                                  label: Text('${item.badgeCount}'),
                                  child: Icon(item.icon),
                                )
                              : Icon(item.icon),
                          selectedIcon: item.badgeCount > 0
                              ? Badge(
                                  label: Text('${item.badgeCount}'),
                                  child: Icon(item.selectedIcon),
                                )
                              : Icon(item.selectedIcon),
                          label: Text(item.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: isTablet
          ? null
          : AppBottomNavBar(
              currentIndex: safeIndex,
              onTap: (i) => context.read<VendorNavCubit>().selectTab(i),
              items: navItems,
            ),
    );
  }
}

class _VendorAccountTab extends StatefulWidget {
  const _VendorAccountTab();

  @override
  State<_VendorAccountTab> createState() => _VendorAccountTabState();
}

class _VendorAccountTabState extends State<_VendorAccountTab> {
  bool _showEnrollSheet = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final auth = context.watch<AuthBloc>().state;
    final workspace = context.watch<VendorWorkspaceCubit>().state;
    final themeMode = context.watch<ThemeCubit>().state;
    final partner = context.watch<PartnerHubCubit>().state.profile;
    final driver = context.watch<DriverHubCubit>().state.profile;
    final worker = context.watch<WorkerHubCubit>().state.profile;
    final ratings = workspace.ratings;
    final activeRole = auth.activeRole ?? 'CUSTOMER';

    final displayName = activeRole == 'PARTNER' && partner != null
        ? (partner.businessName ?? partner.legalName)
        : activeRole == 'DRIVER' && driver != null
            ? '${driver.firstName} ${driver.lastName ?? ''}'.trim()
            : activeRole == 'WORKER' && worker != null
                ? '${worker.firstName} ${worker.lastName ?? ''}'.trim()
                : 'Service Operator';
    final effectiveName = displayName.isEmpty
        ? (auth.user?.mobileNumber ?? 'Vendor Account')
        : displayName;

    return RefreshIndicator(
      onRefresh: () =>
          context.read<VendorWorkspaceCubit>().loadAll(userId: auth.user?.id),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          StaggeredEntrance(
            index: 0,
            child: AppCard(
              gradient: AppGradients.primary,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            effectiveName.substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              effectiveName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (auth.user?.mobileNumber != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                auth.user!.mobileNumber,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.88),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      StatusBadge(status: activeRole, onGradient: true),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _WhiteMetric(
                            icon: Icons.star_rounded,
                            label: 'Rating',
                            value: ratings != null
                                ? '${ratings.averageRating.toStringAsFixed(1)} (${ratings.totalReviews})'
                                : 'New',
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 28,
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                        Expanded(
                          child: _WhiteMetric(
                            icon: Icons.verified_user_outlined,
                            label: 'Roles',
                            value: '${workspace.roles.length} active',
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 28,
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                        Expanded(
                          child: _WhiteMetric(
                            icon: Icons.notifications_active_outlined,
                            label: 'Alerts',
                            value: '${workspace.unreadCount} unread',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Authorized Workspaces',
            icon: Icons.badge_outlined,
            actionLabel: _showEnrollSheet ? 'Hide Enroll' : 'Enroll Role',
            onAction: () =>
                setState(() => _showEnrollSheet = !_showEnrollSheet),
          ),
          const SizedBox(height: AppSpacing.sm),
          StaggeredEntrance(
            index: 1,
            child: AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: workspace.roles.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline_rounded, color: c.primary),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'Currently active as $activeRole. Enroll below to unlock additional provider capabilities.',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        for (int i = 0; i < workspace.roles.length; i++) ...[
                          if (i > 0) const Divider(),
                          AppMenuTile(
                            icon: workspace.roles[i].roleName == 'PARTNER'
                                ? Icons.storefront_rounded
                                : workspace.roles[i].roleName == 'DRIVER'
                                    ? Icons.local_shipping_outlined
                                    : workspace.roles[i].roleName == 'WORKER'
                                        ? Icons.engineering_outlined
                                        : Icons.admin_panel_settings_outlined,
                            title: workspace.roles[i].roleName,
                            subtitle: workspace.roles[i].isOperational
                                ? 'Authorized operational role'
                                : 'Status: ${workspace.roles[i].status}',
                            iconColor: workspace.roles[i].roleName == activeRole
                                ? c.primary
                                : c.secondary,
                            trailingText:
                                workspace.roles[i].roleName == activeRole
                                    ? 'ACTIVE'
                                    : 'SWITCH',
                            trailingBadgeColor:
                                workspace.roles[i].roleName == activeRole
                                    ? c.success
                                    : c.primary,
                            onTap: workspace.roles[i].roleName == activeRole
                                ? null
                                : () async {
                                    try {
                                      await context
                                          .read<AuthBloc>()
                                          .switchRole(
                                              workspace.roles[i].roleName);
                                      if (!context.mounted) return;
                                      context.read<VendorNavCubit>().reset();
                                      await context
                                          .read<VendorWorkspaceCubit>()
                                          .loadAll(userId: auth.user?.id);
                                    } catch (e) {
                                      if (context.mounted) {
                                        AppFeedback.showError(context, e);
                                      }
                                    }
                                  },
                          ),
                        ],
                      ],
                    ),
            ),
          ),

          if (_showEnrollSheet) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 540,
              child: const VendorRoleOnboardingWidget(),
            ),
          ],

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Preferences & Diagnostics',
            icon: Icons.tune_rounded,
          ),
          const SizedBox(height: AppSpacing.sm),
          StaggeredEntrance(
            index: 2,
            child: AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: Column(
                children: [
                  AppMenuTile(
                    icon: Icons.notifications_outlined,
                    title: 'Notifications & Alerts',
                    subtitle: 'Dispatch offers, KYC decisions & payouts',
                    iconColor: c.accent,
                    trailingText: workspace.unreadCount > 0
                        ? '${workspace.unreadCount} new'
                        : null,
                    trailingBadgeColor: c.danger,
                    onTap: () => context.push('/notifications'),
                  ),
                  const Divider(),
                  AppMenuTile(
                    icon: themeMode == ThemeMode.dark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    title: 'Dark Mode',
                    subtitle: themeMode == ThemeMode.dark
                        ? 'Night operations palette active (tap to switch)'
                        : 'Light clarity palette active (tap to switch)',
                    iconColor: c.secondary,
                    trailingText:
                        themeMode == ThemeMode.dark ? 'DARK' : 'LIGHT',
                    trailingBadgeColor: c.secondary,
                    onTap: () => context.read<ThemeCubit>().setThemeMode(
                          themeMode == ThemeMode.dark
                              ? ThemeMode.light
                              : ThemeMode.dark,
                        ),
                  ),
                  const Divider(),
                  AppMenuTile(
                    icon: Icons.dns_outlined,
                    title: 'Backend Server Settings',
                    subtitle: 'Switch API host / configure local diagnostics',
                    iconColor: c.primary,
                    onTap: () => ServerConfigSheet.show(context),
                  ),
                  const Divider(),
                  AppMenuTile(
                    icon: Icons.sync_rounded,
                    title: 'Refresh All Workspaces',
                    subtitle: 'Sync latest Partner, Driver, Worker & Admin state',
                    iconColor: c.info,
                    onTap: () async {
                      await context
                          .read<VendorWorkspaceCubit>()
                          .loadAll(userId: auth.user?.id);
                      if (context.mounted) {
                        AppFeedback.showSuccess(context, 'Workspace refreshed');
                      }
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          AppButton(
            label: 'Sign Out of Operations',
            icon: Icons.logout_rounded,
            variant: AppButtonVariant.danger,
            onPressed: () async {
              final ok = await AppFeedback.showConfirmDialog(
                context,
                title: 'Sign Out',
                message:
                    'You will stop receiving live dispatch notifications on this device until you sign back in.',
                confirmLabel: 'Sign Out',
                isDanger: true,
              );
              if (ok && context.mounted) {
                context.read<VendorWorkspaceCubit>().clear();
                context.read<PartnerHubCubit>().clear();
                context.read<DriverHubCubit>().clear();
                context.read<WorkerHubCubit>().clear();
                context.read<AdminGovernanceCubit>().clear();
                await context.read<AuthBloc>().logout();
              }
            },
          ),
        ],
      ),
    );
  }
}

class _WhiteMetric extends StatelessWidget {
  const _WhiteMetric({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 15, color: Colors.white),
        const SizedBox(width: 5),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class VendorNotificationsTab extends StatelessWidget {
  const VendorNotificationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<VendorWorkspaceCubit>().state;
    final auth = context.watch<AuthBloc>().state;

    return RefreshIndicator(
      onRefresh: () =>
          context.read<VendorWorkspaceCubit>().loadAll(userId: auth.user?.id),
      child: state.notifications.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: const [
                EmptyStateView(
                  icon: Icons.notifications_none_rounded,
                  title: 'No alerts yet',
                  subtitle:
                      'Dispatch offers, KYC verifications, shift assignments and payouts will appear here.',
                ),
              ],
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: state.notifications.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (ctx, i) {
                if (i == 0) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${state.unreadCount} unread updates',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: c.textSecondary,
                            ),
                      ),
                      if (state.unreadCount > 0)
                        TextButton.icon(
                          onPressed: () => context
                              .read<VendorWorkspaceCubit>()
                              .markAllNotificationsRead(),
                          icon: const Icon(Icons.done_all_rounded, size: 17),
                          label: const Text('Mark all read'),
                        ),
                    ],
                  );
                }
                final n = state.notifications[i - 1];
                return StaggeredEntrance(
                  index: i - 1,
                  child: AppCard(
                    backgroundColor: n.isRead
                        ? c.surface
                        : c.primary.withValues(alpha: 0.05),
                    borderColor: n.isRead
                        ? c.border
                        : c.primary.withValues(alpha: 0.3),
                    onTap: () => context
                        .read<VendorWorkspaceCubit>()
                        .markNotificationRead(n.id),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: (n.isRead ? c.textSecondary : c.primary)
                                .withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Icon(
                            n.isRead
                                ? Icons.mark_email_read_outlined
                                : Icons.notifications_active_outlined,
                            color: n.isRead ? c.textSecondary : c.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                n.message,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                AppFormatters.dateTime(n.createdAt),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: c.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        if (!n.isRead)
                          Container(
                            width: 9,
                            height: 9,
                            margin: const EdgeInsets.only(top: 6),
                            decoration: BoxDecoration(
                              color: c.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class VendorNotificationsScreen extends StatelessWidget {
  const VendorNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final unread = context.watch<VendorWorkspaceCubit>().state.unreadCount;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/hub'),
        ),
        title: Row(
          children: [
            const Text('Notifications'),
            if (unread > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: c.danger.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Text(
                  '$unread new',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: c.danger,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      body: const VendorNotificationsTab(),
    );
  }
}
