import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/bloc/vendor_cubits.dart';
import '../data/partner_repository.dart';

class PartnerDashboardTab extends StatefulWidget {
  const PartnerDashboardTab({super.key});

  @override
  State<PartnerDashboardTab> createState() => _PartnerDashboardTabState();
}

class _PartnerDashboardTabState extends State<PartnerDashboardTab> {
  bool? _onlineOverride;
  bool _toggling = false;
  final _latCtrl = TextEditingController(text: '12.9716');
  final _lngCtrl = TextEditingController(text: '77.5946');
  bool _sendingLoc = false;

  @override
  void dispose() {
    _latCtrl.dispose();
    _lngCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleOnline(bool next) async {
    if (_toggling) return;
    setState(() => _toggling = true);
    try {
      final res =
          await context.read<PartnerRepository>().toggleAvailability(next);
      if (mounted) {
        setState(() => _onlineOverride = res.isOnline);
        AppFeedback.showSuccess(
          context,
          res.isOnline
              ? 'You are now ONLINE for bookings.'
              : 'You are now OFFLINE.',
        );
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _toggling = false);
    }
  }

  Future<void> _sendLocation() async {
    final lat = double.tryParse(_latCtrl.text.trim());
    final lng = double.tryParse(_lngCtrl.text.trim());
    if (lat == null || lng == null || _sendingLoc) return;
    setState(() => _sendingLoc = true);
    try {
      final repo = context.read<PartnerRepository>();
      final socket = context.read<CoreServices>().socketService;
      await repo.updateLocation(latitude: lat, longitude: lng);
      socket.emitLocationUpdate(latitude: lat, longitude: lng);
      if (mounted) {
        AppFeedback.showSuccess(context, 'Live GPS telemetry broadcasted.');
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _sendingLoc = false);
    }
  }

  String? _nextStatus(String current) {
    switch (current) {
      case 'ACCEPTED':
        return 'PARTNER_ON_THE_WAY';
      case 'PARTNER_ON_THE_WAY':
        return 'ARRIVED';
      case 'ARRIVED':
        return 'IN_PROGRESS';
      case 'IN_PROGRESS':
        return 'COMPLETED';
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<PartnerHubCubit>().state;
    final profile = state.profile;
    final isOnline = _onlineOverride ?? (profile?.availability?.isOnline ?? false);
    final offers = state.offers;
    final bookings = state.bookings;

    return RefreshIndicator(
      onRefresh: () => context.read<PartnerHubCubit>().loadAll(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          if (state.loading && profile == null)
            const LoadingShimmerList(itemCount: 1, itemHeight: 112)
          else if (state.error != null && profile == null)
            ErrorRetryView(
              error: state.error!,
              onRetry: () => context.read<PartnerHubCubit>().loadAll(),
            )
          else if (profile == null)
            const EmptyStateView(
              icon: Icons.storefront_outlined,
              title: 'No Partner Profile',
              subtitle:
                  'Submit a Partner application from the Onboarding tab first.',
            )
          else
            StaggeredEntrance(
              index: 0,
              child: AppCard(
                gradient: profile.approvalStatus == 'APPROVED'
                    ? AppGradients.primary
                    : null,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: profile.approvalStatus == 'APPROVED'
                                ? Colors.white.withValues(alpha: 0.18)
                                : c.primary.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Icon(
                            Icons.storefront_rounded,
                            color: profile.approvalStatus == 'APPROVED'
                                ? Colors.white
                                : c.primary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.businessName ?? profile.legalName,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color:
                                          profile.approvalStatus == 'APPROVED'
                                              ? Colors.white
                                              : null,
                                    ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${profile.profileType} • ${profile.documentsCount} docs • ${profile.skillsCount} skills',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color:
                                          profile.approvalStatus == 'APPROVED'
                                              ? Colors.white
                                                  .withValues(alpha: 0.86)
                                              : c.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          status: profile.approvalStatus,
                          onGradient: profile.approvalStatus == 'APPROVED',
                        ),
                      ],
                    ),
                    if (profile.rejectionReason != null &&
                        profile.rejectionReason!.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: c.danger.withValues(alpha: 0.1),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Text(
                          'Rejection Reason: ${profile.rejectionReason}',
                          style: TextStyle(
                            color: c.danger,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                    if (profile.approvalStatus == 'APPROVED') ...[
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Duty Availability',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    isOnline
                                        ? 'Live — receiving incoming dispatch offers'
                                        : 'Switch ON to accept new bookings',
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.85),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: isOnline,
                              onChanged: _toggling ? null : _toggleOnline,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

          if (profile != null && profile.approvalStatus == 'APPROVED') ...[
            const SizedBox(height: AppSpacing.md),
            StaggeredEntrance(
              index: 1,
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: c.secondary.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                          child: Icon(
                            Icons.my_location_rounded,
                            size: 18,
                            color: c.secondary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Live GPS Telemetry',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: _latCtrl,
                            label: 'GPS Lat',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: AppTextField(
                            controller: _lngCtrl,
                            label: 'GPS Lng',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        AppButton(
                          label: 'Ping',
                          icon: Icons.radar_rounded,
                          expand: false,
                          isLoading: _sendingLoc,
                          onPressed: _sendLocation,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Incoming Dispatch Offers',
            icon: Icons.bolt_rounded,
            iconColor: c.accent,
            count: offers.length,
          ),
          const SizedBox(height: AppSpacing.sm),
          if (state.loading && offers.isEmpty)
            const LoadingShimmerList(itemCount: 2, itemHeight: 92)
          else if (offers.isEmpty)
            const AppCard(
              child: EmptyStateView(
                icon: Icons.notifications_paused_outlined,
                title: 'No Pending Offers',
                subtitle: 'Stay online to receive nearby job offers.',
              ),
            )
          else
            Column(
              children: [
                for (int i = 0; i < offers.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: StaggeredEntrance(
                      index: i + 1,
                      child: AppCard(
                        borderColor: c.secondary.withValues(alpha: 0.45),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: c.secondary.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusSm,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.flash_on_rounded,
                                    size: 18,
                                    color: c.secondary,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${offers[i].bookingNumber} â€¢ ${AppFormatters.humanStatus(offers[i].bookingType)}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                      Text(
                                        'Scheduled: ${AppFormatters.dateTime(offers[i].scheduledAt)}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                if (offers[i].totalFare != null)
                                  Text(
                                    AppFormatters.currency(offers[i].totalFare),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                      color: c.primary,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Row(
                              children: [
                                Expanded(
                                  child: AppButton(
                                    label: 'Decline',
                                    icon: Icons.close_rounded,
                                    variant: AppButtonVariant.outline,
                                    height: 40,
                                    onPressed: () async {
                                      try {
                                        await context
                                            .read<PartnerRepository>()
                                            .rejectPartnerOffer(
                                                offers[i].assignmentId);
                                        if (context.mounted) {
                                          await context
                                              .read<PartnerHubCubit>()
                                              .refreshOffersAndBookings();
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          AppFeedback.showError(context, e);
                                        }
                                      }
                                    },
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: AppButton(
                                    label: 'Accept Job',
                                    icon: Icons.check_circle_outline_rounded,
                                    variant: AppButtonVariant.success,
                                    height: 40,
                                    onPressed: () async {
                                      try {
                                        await context
                                            .read<PartnerRepository>()
                                            .acceptPartnerOffer(
                                                offers[i].assignmentId);
                                        if (!context.mounted) return;
                                        await context
                                            .read<PartnerHubCubit>()
                                            .refreshOffersAndBookings();
                                        if (context.mounted) {
                                          AppFeedback.showSuccess(
                                            context,
                                            'Job accepted!',
                                          );
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          AppFeedback.showError(context, e);
                                        }
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Assigned Bookings',
            icon: Icons.assignment_outlined,
            count: bookings.length,
          ),
          const SizedBox(height: AppSpacing.sm),
          if (state.loading && bookings.isEmpty)
            const LoadingShimmerList(itemCount: 2, itemHeight: 90)
          else if (bookings.isEmpty)
            const AppCard(
              child: EmptyStateView(
                icon: Icons.work_outline_rounded,
                title: 'No Assigned Partner Jobs',
                subtitle: 'Accepted offers will show up here.',
              ),
            )
          else
            Column(
              children: [
                for (int i = 0; i < bookings.length; i++) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: StaggeredEntrance(
                      index: i + 2,
                      child: Builder(
                        builder: (ctx) {
                          final b = bookings[i];
                          final next = _nextStatus(b.bookingStatus);
                          final accent =
                              StatusBadge.colorForStatus(context, b.bookingStatus);
                          return AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: accent.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(
                                          AppSpacing.radiusSm,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.receipt_long_rounded,
                                        size: 18,
                                        color: accent,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${b.bookingNumber} (${AppFormatters.humanStatus(b.bookingType)})',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall,
                                          ),
                                          Text(
                                            'Scheduled: ${AppFormatters.dateTime(b.scheduledAt)}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    StatusBadge(
                                      status: b.bookingStatus,
                                      compact: true,
                                    ),
                                  ],
                                ),
                                if (b.fareBreakdown != null) ...[
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    'Gross Value: ${AppFormatters.currency(b.fareBreakdown!.totalFare)}',
                                    style: TextStyle(
                                      color: c.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                                if (next != null) ...[
                                  const SizedBox(height: AppSpacing.sm),
                                  AppButton(
                                    label:
                                        'Mark ${AppFormatters.humanStatus(next)}',
                                    icon: Icons.arrow_forward_rounded,
                                    height: 40,
                                    onPressed: () async {
                                      try {
                                        await context
                                            .read<PartnerRepository>()
                                            .transitionBookingStatus(b.id, next);
                                        if (!context.mounted) return;
                                        await context
                                            .read<PartnerHubCubit>()
                                            .refreshOffersAndBookings();
                                        if (context.mounted) {
                                          await context
                                              .read<PartnerHubCubit>()
                                              .refreshWallet();
                                          if (context.mounted) {
                                            AppFeedback.showSuccess(
                                              context,
                                              'Updated to ${AppFormatters.humanStatus(next)}',
                                            );
                                          }
                                        }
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
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
