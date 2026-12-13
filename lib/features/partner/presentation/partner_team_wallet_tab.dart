import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/bloc/vendor_cubits.dart';
import '../../shared/models/vendor_models.dart';
import '../data/partner_repository.dart';

class PartnerTeamWalletTab extends StatelessWidget {
  const PartnerTeamWalletTab({super.key});

  Future<void> _showTokenOnceDialog(
    BuildContext context, {
    required String title,
    required String? token,
  }) async {
    if (token == null || token.isEmpty) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Share this one-time invitation token securely with your invitee:',
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ctx.colors.background,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: ctx.colors.border),
              ),
              child: SelectableText(
                token,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: token));
              AppFeedback.showSuccess(ctx, 'Token copied.');
            },
            child: const Text('Copy Token'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Future<void> _inviteMemberDialog(
    BuildContext context, {
    required bool isWorker,
  }) async {
    final res = await showDialog<({String mobile, String name, String role})>(
      context: context,
      builder: (_) => _InviteMemberDialog(isWorker: isWorker),
    );
    if (res == null || !context.mounted) return;

    try {
      final repo = context.read<PartnerRepository>();
      if (isWorker) {
        final inv = await repo.inviteWorker(
          invitedMobile: res.mobile,
          workerName: res.name,
          proposedRole: res.role,
        );
        if (!context.mounted) return;
        await context.read<PartnerHubCubit>().loadAll();
        if (context.mounted) {
          await _showTokenOnceDialog(
            context,
            title: 'Worker Invitation Sent',
            token: inv.invitationToken,
          );
        }
      } else {
        final inv = await repo.inviteDriver(
          invitedMobile: res.mobile,
          driverName: res.name,
        );
        if (!context.mounted) return;
        await context.read<PartnerHubCubit>().loadAll();
        if (context.mounted) {
          await _showTokenOnceDialog(
            context,
            title: 'Driver Invitation Sent',
            token: inv.invitationToken,
          );
        }
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _scheduleShiftDialog(BuildContext context) async {
    final state = context.read<PartnerHubCubit>().state;
    final drivers = state.affiliatedDrivers;
    final vehicles = state.vehicles;
    if (drivers.isEmpty || vehicles.isEmpty) {
      AppFeedback.showInfo(
        context,
        'Need at least one affiliated driver and one registered vehicle to schedule a shift.',
      );
      return;
    }

    final res =
        await showDialog<({String driverId, String vehicleId, String notes})>(
      context: context,
      builder: (_) => _ScheduleShiftDialog(
        drivers: drivers,
        vehicles: vehicles,
      ),
    );
    if (res == null || !context.mounted) return;

    final start = DateTime.now().add(const Duration(minutes: 15));
    try {
      await context.read<PartnerRepository>().scheduleDriverShift(
            driverId: res.driverId,
            vehicleId: res.vehicleId,
            startTime: start,
            endTime: start.add(const Duration(hours: 8)),
            notes: res.notes,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, 'Driver vehicle shift scheduled.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _withdrawDialog(BuildContext context, double maxAvail) async {
    final amt = await showDialog<double>(
      context: context,
      builder: (_) => _WithdrawDialog(maxAvail: maxAvail),
    );
    if (amt == null || amt <= 0 || !context.mounted) return;

    try {
      await context.read<PartnerRepository>().withdrawFromWallet(amount: amt);
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().refreshWallet();
      if (context.mounted) {
        AppFeedback.showSuccess(context, 'Withdrawal processed!');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<PartnerHubCubit>().state;
    final w = state.wallet;
    final drivers = state.affiliatedDrivers;
    final driverInvites = state.driverInvitations;
    final workers = state.affiliatedWorkers;
    final workerInvites = state.workerInvitations;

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
          // Gradient Partner Wallet Hero Card
          if (state.loading && w == null)
            const LoadingShimmerList(itemCount: 1, itemHeight: 132)
          else if (w != null)
            StaggeredEntrance(
              index: 0,
              child: AppCard(
                gradient: AppGradients.primary,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusMd),
                              ),
                              child: const Icon(
                                Icons.account_balance_wallet_outlined,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            const Text(
                              'Partner Wallet',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: c.primary,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                          ),
                          onPressed: w.availableBalance > 0
                              ? () => _withdrawDialog(
                                    context,
                                    w.availableBalance,
                                  )
                              : null,
                          icon: const Icon(Icons.south_west_rounded, size: 16),
                          label: const Text('Withdraw'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      AppFormatters.currency(w.availableBalance),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Total Earned: ${AppFormatters.currency(w.totalEarned)} â€¢ Withdrawn: ${AppFormatters.currency(w.totalWithdrawn)}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.88),
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            const AppCard(
              child: EmptyStateView(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Wallet Unavailable',
                subtitle: 'Wallet unlocks once partner onboarding is approved.',
              ),
            ),

          if (w != null && w.transactions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            SectionHeader(
              title: 'Recent Wallet Ledger',
              icon: Icons.receipt_long_outlined,
              count: w.transactions.take(5).length,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Column(
                children: [
                  for (int i = 0; i < w.transactions.take(5).length; i++) ...[
                    if (i > 0) const Divider(),
                    Builder(
                      builder: (ctx) {
                        final t = w.transactions[i];
                        final isCredit = t.transactionType.contains('CREDIT');
                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: (isCredit ? c.success : c.danger)
                                  .withValues(alpha: 0.12),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusSm),
                            ),
                            child: Icon(
                              isCredit
                                  ? Icons.arrow_downward_rounded
                                  : Icons.arrow_upward_rounded,
                              size: 16,
                              color: isCredit ? c.success : c.danger,
                            ),
                          ),
                          title: Text(
                            AppFormatters.humanStatus(t.transactionType),
                          ),
                          subtitle: Text(
                            t.description ?? AppFormatters.dateTime(t.createdAt),
                          ),
                          trailing: Text(
                            AppFormatters.currency(t.amount),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: isCredit ? c.success : c.danger,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],

          const SizedBox(height: AppSpacing.lg),

          // Fleet Drivers Section
          Row(
            children: [
              Expanded(
                child: SectionHeader(
                  title: 'Fleet Drivers',
                  icon: Icons.local_shipping_outlined,
                  iconColor: c.secondary,
                  count: drivers.length,
                ),
              ),
              TextButton.icon(
                onPressed: () =>
                    _inviteMemberDialog(context, isWorker: false),
                icon: const Icon(Icons.person_add_outlined, size: 18),
                label: const Text('Invite'),
              ),
              TextButton.icon(
                onPressed: () => _scheduleShiftDialog(context),
                icon: const Icon(Icons.schedule_outlined, size: 18),
                label: const Text('Shift'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && drivers.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 68)
          else if (drivers.isEmpty)
            const AppCard(child: Text('No affiliated drivers yet.'))
          else
            Column(
              children: drivers
                  .map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: c.secondary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusMd,
                                ),
                              ),
                              child: Icon(
                                Icons.drive_eta_rounded,
                                color: c.secondary,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    a.driverName ?? 'Driver #${a.driverId}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall,
                                  ),
                                  Text(
                                    a.driverMobile ?? '',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () async {
                                final reason =
                                    await AppFeedback.showReasonBottomSheet(
                                  context,
                                  title: 'Terminate Driver Affiliation',
                                  subtitle: 'Reason is recorded in audit logs.',
                                  minLength: 3,
                                );
                                if (reason == null || !context.mounted) return;
                                try {
                                  await context
                                      .read<PartnerRepository>()
                                      .terminateDriverAffiliation(a.id, reason);
                                  if (context.mounted) {
                                    await context
                                        .read<PartnerHubCubit>()
                                        .loadAll();
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                }
                              },
                              child: Text(
                                'End',
                                style: TextStyle(color: c.danger),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ...driverInvites
              .where((i) => i.invitationStatus == 'PENDING')
              .map(
                (i) => Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: AppCard(
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.mail_outline, color: c.warning),
                      title: Text('Pending Driver Invite: ${i.invitedMobile}'),
                      trailing: TextButton(
                        onPressed: () async {
                          final reason =
                              await AppFeedback.showReasonBottomSheet(
                            context,
                            title: 'Revoke Driver Invitation',
                            subtitle: 'Enter revocation reason',
                            minLength: 3,
                          );
                          if (reason == null || !context.mounted) return;
                          try {
                            await context
                                .read<PartnerRepository>()
                                .revokeDriverInvitation(i.id, reason);
                            if (context.mounted) {
                              await context.read<PartnerHubCubit>().loadAll();
                            }
                          } catch (e) {
                            if (context.mounted) {
                              AppFeedback.showError(context, e);
                            }
                          }
                        },
                        child: const Text('Revoke'),
                      ),
                    ),
                  ),
                ),
              ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Scheduled Driver Shifts',
            icon: Icons.event_note_outlined,
            iconColor: c.primary,
            count: state.driverAssignments.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.driverAssignments.isEmpty)
            const AppCard(child: Text('No scheduled driver vehicle shifts yet.'))
          else
            Column(
              children: state.driverAssignments
                  .map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${s.driverName ?? 'Driver #${s.driverId}'} • ${s.registrationNumber ?? 'Vehicle #${s.vehicleId}'}',
                                    style:
                                        Theme.of(context).textTheme.titleSmall,
                                  ),
                                ),
                                StatusBadge(
                                  status: s.assignmentStatus,
                                  compact: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Start: ${AppFormatters.dateTime(s.startTime)}'
                              '${s.endTime != null ? ' • End: ${AppFormatters.dateTime(s.endTime!)}' : ''}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            if (s.cancellationReason != null &&
                                s.cancellationReason!.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Cancel Note: ${s.cancellationReason}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: c.danger,
                                ),
                              ),
                            ],
                            if (s.assignmentStatus == 'SCHEDULED' ||
                                s.assignmentStatus == 'PENDING' ||
                                s.assignmentStatus ==
                                    'CANCELLATION_REQUESTED') ...[
                              const SizedBox(height: AppSpacing.xs),
                              Wrap(
                                spacing: AppSpacing.xs,
                                children: [
                                  if (s.assignmentStatus == 'SCHEDULED' ||
                                      s.assignmentStatus == 'PENDING')
                                    TextButton(
                                      onPressed: () async {
                                        final reason = await AppFeedback
                                            .showReasonBottomSheet(
                                          context,
                                          title: 'Cancel Driver Shift',
                                          subtitle:
                                              'Provide cancellation reason for audit',
                                          minLength: 3,
                                        );
                                        if (reason == null || !context.mounted) {
                                          return;
                                        }
                                        try {
                                          await context
                                              .read<PartnerRepository>()
                                              .cancelDriverAssignment(
                                                s.id,
                                                reason,
                                              );
                                          if (context.mounted) {
                                            await context
                                                .read<PartnerHubCubit>()
                                                .loadAll();
                                          }
                                        } catch (e) {
                                          if (context.mounted) {
                                            AppFeedback.showError(context, e);
                                          }
                                        }
                                      },
                                      child: Text(
                                        'Cancel Shift',
                                        style: TextStyle(color: c.danger),
                                      ),
                                    ),
                                  if (s.assignmentStatus ==
                                      'CANCELLATION_REQUESTED')
                                    ElevatedButton(
                                      onPressed: () async {
                                        final reason = await AppFeedback
                                            .showReasonBottomSheet(
                                          context,
                                          title: 'Approve Driver Cancellation',
                                          subtitle:
                                              'Confirm driver reason for short-notice cancellation',
                                          minLength: 3,
                                        );
                                        if (reason == null || !context.mounted) {
                                          return;
                                        }
                                        try {
                                          await context
                                              .read<PartnerRepository>()
                                              .approveDriverCancellation(
                                                s.id,
                                                driverCancellationReason:
                                                    reason,
                                              );
                                          if (context.mounted) {
                                            await context
                                                .read<PartnerHubCubit>()
                                                .loadAll();
                                          }
                                        } catch (e) {
                                          if (context.mounted) {
                                            AppFeedback.showError(context, e);
                                          }
                                        }
                                      },
                                      child: const Text('Approve Cancel'),
                                    ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          // Field Workers Section
          SectionHeader(
            title: 'Field Workers',
            icon: Icons.engineering_outlined,
            iconColor: c.accent,
            count: workers.length,
            actionLabel: 'Invite Worker',
            onAction: () => _inviteMemberDialog(context, isWorker: true),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && workers.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 68)
          else if (workers.isEmpty)
            const AppCard(child: Text('No affiliated workers yet.'))
          else
            Column(
              children: workers
                  .map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: c.accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusMd,
                                ),
                              ),
                              child: Icon(
                                Icons.engineering_rounded,
                                color: c.accent,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${a.workerFirstName ?? ''} ${a.workerLastName ?? ''}'
                                        .trim(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall,
                                  ),
                                  Text(
                                    '${a.workerMobile ?? ''} â€¢ ${a.workerType ?? ''}',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () async {
                                final reason =
                                    await AppFeedback.showReasonBottomSheet(
                                  context,
                                  title: 'End Worker Affiliation',
                                  subtitle: 'Reason will be audited.',
                                  minLength: 3,
                                );
                                if (reason == null || !context.mounted) return;
                                try {
                                  await context
                                      .read<PartnerRepository>()
                                      .terminateWorkerAffiliation(a.id, reason);
                                  if (context.mounted) {
                                    await context
                                        .read<PartnerHubCubit>()
                                        .loadAll();
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                }
                              },
                              child: Text(
                                'Terminate',
                                style: TextStyle(color: c.danger),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ...workerInvites
              .where((i) => i.invitationStatus == 'PENDING')
              .map(
                (i) => Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: AppCard(
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.mail_outline, color: c.accent),
                      title: Text('Worker Invite: ${i.invitedMobile}'),
                      trailing: Wrap(
                        spacing: 4,
                        children: [
                          TextButton(
                            onPressed: () async {
                              try {
                                final updated = await context
                                    .read<PartnerRepository>()
                                    .resendWorkerInvitation(i.id);
                                if (!context.mounted) return;
                                await context
                                    .read<PartnerHubCubit>()
                                    .loadAll();
                                if (context.mounted) {
                                  await _showTokenOnceDialog(
                                    context,
                                    title: 'Rotated Invitation Token',
                                    token: updated.invitationToken,
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              }
                            },
                            child: const Text('Resend'),
                          ),
                          TextButton(
                            onPressed: () async {
                              final reason =
                                  await AppFeedback.showReasonBottomSheet(
                                context,
                                title: 'Revoke Worker Invitation',
                                subtitle: 'Provide reason',
                                minLength: 3,
                              );
                              if (reason == null || !context.mounted) return;
                              try {
                                await context
                                    .read<PartnerRepository>()
                                    .revokeWorkerInvitation(i.id, reason);
                                if (context.mounted) {
                                  await context
                                      .read<PartnerHubCubit>()
                                      .loadAll();
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              }
                            },
                            child: const Text('Revoke'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _InviteMemberDialog extends StatefulWidget {
  const _InviteMemberDialog({required this.isWorker});

  final bool isWorker;

  @override
  State<_InviteMemberDialog> createState() => _InviteMemberDialogState();
}

class _InviteMemberDialogState extends State<_InviteMemberDialog> {
  final _formKey = GlobalKey<FormState>();
  final _mobileCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _roleCtrl = TextEditingController();

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _nameCtrl.dispose();
    _roleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.isWorker ? 'Invite Worker' : 'Invite Driver'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              controller: _mobileCtrl,
              label: 'Mobile Number',
              prefixText: '+91 ',
              validator: (v) => AppValidators.mobileNumber(v),
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _nameCtrl, label: 'Name (Optional)'),
            if (widget.isWorker) ...[
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _roleCtrl,
                label: 'Proposed Role (e.g. HELPER)',
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Send Invite',
          expand: false,
          height: 40,
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              Navigator.of(context).pop((
                mobile: _mobileCtrl.text.trim(),
                name: _nameCtrl.text.trim(),
                role: _roleCtrl.text.trim(),
              ));
            }
          },
        ),
      ],
    );
  }
}

class _ScheduleShiftDialog extends StatefulWidget {
  const _ScheduleShiftDialog({
    required this.drivers,
    required this.vehicles,
  });

  final List<DriverAffiliationModel> drivers;
  final List<VehicleModel> vehicles;

  @override
  State<_ScheduleShiftDialog> createState() => _ScheduleShiftDialogState();
}

class _ScheduleShiftDialogState extends State<_ScheduleShiftDialog> {
  late String _driverId;
  late String _vehicleId;
  final _notesCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _driverId = widget.drivers.first.driverId;
    _vehicleId = widget.vehicles.first.id;
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Schedule Vehicle Shift'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _driverId,
            decoration: const InputDecoration(labelText: 'Driver'),
            items: widget.drivers
                .map(
                  (d) => DropdownMenuItem(
                    value: d.driverId,
                    child: Text(d.driverName ?? 'Driver #${d.driverId}'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _driverId = v ?? _driverId),
          ),
          const SizedBox(height: AppSpacing.xs),
          DropdownButtonFormField<String>(
            initialValue: _vehicleId,
            decoration: const InputDecoration(labelText: 'Vehicle'),
            items: widget.vehicles
                .map(
                  (v) => DropdownMenuItem(
                    value: v.id,
                    child: Text(v.registrationNumber),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _vehicleId = v ?? _vehicleId),
          ),
          const SizedBox(height: AppSpacing.xs),
          AppTextField(controller: _notesCtrl, label: 'Shift Notes (Optional)'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Assign 8h Shift',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop((
            driverId: _driverId,
            vehicleId: _vehicleId,
            notes: _notesCtrl.text.trim(),
          )),
        ),
      ],
    );
  }
}

class _WithdrawDialog extends StatefulWidget {
  const _WithdrawDialog({required this.maxAvail});

  final double maxAvail;

  @override
  State<_WithdrawDialog> createState() => _WithdrawDialogState();
}

class _WithdrawDialogState extends State<_WithdrawDialog> {
  final _amtCtrl = TextEditingController();

  @override
  void dispose() {
    _amtCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Withdraw Wallet Funds'),
      content: AppTextField(
        controller: _amtCtrl,
        label: 'Amount (Max ${AppFormatters.currency(widget.maxAvail)})',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Withdraw',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop(
            double.tryParse(_amtCtrl.text.trim()) ?? 0,
          ),
        ),
      ],
    );
  }
}
