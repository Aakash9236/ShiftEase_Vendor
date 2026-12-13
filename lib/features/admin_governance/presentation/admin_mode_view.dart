import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/bloc/vendor_cubits.dart';
import '../../shared/models/vendor_models.dart';
import '../../shared/presentation/binary_doc_viewer.dart';
import '../data/admin_governance_repository.dart';

class AdminModeView extends StatefulWidget {
  const AdminModeView({super.key});

  @override
  State<AdminModeView> createState() => _AdminModeViewState();
}

class _AdminModeViewState extends State<AdminModeView> {
  final _dispatchBookingIdCtrl = TextEditingController();

  @override
  void dispose() {
    _dispatchBookingIdCtrl.dispose();
    super.dispose();
  }

  Future<void> _refreshAll() => context.read<AdminGovernanceCubit>().loadAll();

  Future<void> _openPartnerDossier(String partnerId) async {
    final repo = context.read<AdminGovernanceRepository>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EntityDossierSheet(
        title: 'Partner Dossier #$partnerId',
        loader: () => repo.getPartnerDossier(partnerId),
        docFilePath: (docId) => ApiPaths.adminPartnerDocFile(docId),
        onVerifyDoc: repo.verifyPartnerDoc,
        onRejectDoc: repo.rejectPartnerDoc,
        onVerifySkill: repo.verifyPartnerSkill,
        onRejectSkill: (sid, _) => repo.rejectPartnerSkill(sid),
        onApproveEntity: () => repo.approvePartner(partnerId),
        onRejectEntity: (r) => repo.rejectPartner(partnerId, r),
        onSuspendEntity: (r) => repo.suspendPartner(partnerId, r),
        onSuccessRefresh: _refreshAll,
      ),
    );
  }

  Future<void> _openVehicleDossier(String vehicleId) async {
    final repo = context.read<AdminGovernanceRepository>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EntityDossierSheet(
        title: 'Vehicle Dossier #$vehicleId',
        loader: () => repo.getVehicleDossier(vehicleId),
        docFilePath: (docId) => ApiPaths.adminVehicleDocFile(docId),
        onVerifyDoc: repo.verifyVehicleDoc,
        onRejectDoc: repo.rejectVehicleDoc,
        onApproveEntity: () => repo.approveVehicle(vehicleId),
        onRejectEntity: (r) => repo.rejectVehicle(vehicleId, r),
        onSuspendEntity: (r) => repo.suspendVehicle(vehicleId, r),
        onReactivateEntity: () => repo.reactivateVehicle(vehicleId),
        onTransferVehicle: ({
          required String targetPartnerId,
          required String transferReason,
          String? newOwnershipType,
          String? newOwnerName,
        }) =>
            repo.transferVehicleOwnership(
          vehicleId,
          targetPartnerId: targetPartnerId,
          transferReason: transferReason,
          newOwnershipType: newOwnershipType,
          newOwnerName: newOwnerName,
        ),
        onSuccessRefresh: _refreshAll,
      ),
    );
  }

  Future<void> _openDriverDossier(String driverId) async {
    final repo = context.read<AdminGovernanceRepository>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EntityDossierSheet(
        title: 'Driver Dossier #$driverId',
        loader: () => repo.getDriverDossier(driverId),
        docFilePath: (docId) => ApiPaths.adminDriverDocFile(docId),
        onVerifyDoc: repo.verifyDriverDoc,
        onRejectDoc: repo.rejectDriverDoc,
        onApproveEntity: () => repo.approveDriver(driverId),
        onRejectEntity: (r) => repo.rejectDriver(driverId, r),
        onSuspendEntity: (r) => repo.suspendDriver(driverId, r),
        onReactivateEntity: () => repo.reactivateDriver(driverId),
        onSuccessRefresh: _refreshAll,
      ),
    );
  }

  Future<void> _openWorkerDossier(String workerId) async {
    final repo = context.read<AdminGovernanceRepository>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EntityDossierSheet(
        title: 'Worker Dossier #$workerId',
        loader: () => repo.getWorkerDossier(workerId),
        docFilePath: (docId) => ApiPaths.adminWorkerDocFile(docId),
        onVerifyDoc: repo.verifyWorkerDoc,
        onRejectDoc: repo.rejectWorkerDoc,
        onVerifySkill: repo.verifyWorkerSkill,
        onRejectSkill: repo.rejectWorkerSkill,
        onApproveEntity: () => repo.approveWorker(workerId),
        onRejectEntity: (r) => repo.rejectWorker(workerId, r),
        onSuspendEntity: (r) => repo.suspendWorker(workerId, r),
        onReactivateEntity: () => repo.reactivateWorker(workerId),
        onSuccessRefresh: _refreshAll,
      ),
    );
  }

  Future<void> _openLookupDossierDialog() async {
    String entityType = 'PARTNER';
    final idCtrl = TextEditingController();
    final picked = await showDialog<({String type, String id})>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: const Text('Inspect Any Entity Dossier'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: entityType,
                decoration: const InputDecoration(labelText: 'Entity Type'),
                items: const [
                  DropdownMenuItem(value: 'PARTNER', child: Text('Partner')),
                  DropdownMenuItem(value: 'VEHICLE', child: Text('Vehicle')),
                  DropdownMenuItem(value: 'DRIVER', child: Text('Driver')),
                  DropdownMenuItem(value: 'WORKER', child: Text('Worker')),
                ],
                onChanged: (v) => setS(() => entityType = v ?? entityType),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: idCtrl,
                label: 'Entity ID',
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            AppButton(
              label: 'Inspect',
              expand: false,
              height: 40,
              onPressed: () => Navigator.of(ctx).pop(
                (type: entityType, id: idCtrl.text.trim()),
              ),
            ),
          ],
        ),
      ),
    );
    idCtrl.dispose();
    if (picked == null || picked.id.isEmpty || !mounted) return;
    switch (picked.type) {
      case 'PARTNER':
        await _openPartnerDossier(picked.id);
      case 'VEHICLE':
        await _openVehicleDossier(picked.id);
      case 'DRIVER':
        await _openDriverDossier(picked.id);
      case 'WORKER':
        await _openWorkerDossier(picked.id);
    }
  }

  Future<void> _refundPaymentDialog() async {
    final payIdCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();
    final res = await showDialog<({String id, double amt, String reason})>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Issue Payment Refund'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              controller: payIdCtrl,
              label: 'Payment ID',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: amtCtrl,
              label: 'Refund Amount',
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: reasonCtrl,
              label: 'Refund Reason',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          AppButton(
            label: 'Refund',
            variant: AppButtonVariant.danger,
            expand: false,
            height: 40,
            onPressed: () {
              final amt = double.tryParse(amtCtrl.text.trim()) ?? 0;
              Navigator.of(ctx).pop((
                id: payIdCtrl.text.trim(),
                amt: amt,
                reason: reasonCtrl.text.trim(),
              ));
            },
          ),
        ],
      ),
    );
    payIdCtrl.dispose();
    amtCtrl.dispose();
    reasonCtrl.dispose();
    if (res == null || res.id.isEmpty || res.amt <= 0 || !mounted) return;
    try {
      await context.read<AdminGovernanceRepository>().refundPayment(
            res.id,
            refundAmount: res.amt,
            refundReason: res.reason,
          );
      if (mounted) {
        AppFeedback.showSuccess(context, 'Refund processed for payment #${res.id}.');
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _manageUserRoleDialog() async {
    final userCtrl = TextEditingController();
    String role = 'ADMIN';
    bool revoke = false;
    final res = await showDialog<({String userId, String role, bool revoke})>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: const Text('Super Admin Role Governance'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: userCtrl,
                label: 'Target User ID',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                initialValue: role,
                decoration: const InputDecoration(labelText: 'Role'),
                items: const [
                  DropdownMenuItem(value: 'CUSTOMER', child: Text('CUSTOMER')),
                  DropdownMenuItem(value: 'PARTNER', child: Text('PARTNER')),
                  DropdownMenuItem(value: 'DRIVER', child: Text('DRIVER')),
                  DropdownMenuItem(value: 'WORKER', child: Text('WORKER')),
                  DropdownMenuItem(value: 'ADMIN', child: Text('ADMIN')),
                  DropdownMenuItem(value: 'SUPER_ADMIN', child: Text('SUPER_ADMIN')),
                ],
                onChanged: (v) => setS(() => role = v ?? role),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Revoke role instead of assign'),
                value: revoke,
                onChanged: (v) => setS(() => revoke = v),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            AppButton(
              label: revoke ? 'Revoke' : 'Assign',
              expand: false,
              height: 40,
              onPressed: () => Navigator.of(ctx).pop((
                userId: userCtrl.text.trim(),
                role: role,
                revoke: revoke,
              )),
            ),
          ],
        ),
      ),
    );
    userCtrl.dispose();
    if (res == null || res.userId.isEmpty || !mounted) return;
    try {
      final repo = context.read<AdminGovernanceRepository>();
      if (res.revoke) {
        await repo.revokeUserRole(res.userId, res.role);
      } else {
        await repo.assignUserRole(res.userId, res.role);
      }
      if (mounted) {
        AppFeedback.showSuccess(
          context,
          'Role ${res.role} ${res.revoke ? 'revoked from' : 'assigned to'} user #${res.userId}.',
        );
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _assignRolePermissionDialog() async {
    final perms = context.read<AdminGovernanceCubit>().state.permissions;
    final roleIdCtrl = TextEditingController();
    final permCtrl = TextEditingController(
      text: perms.isNotEmpty ? perms.first.permissionCode : '',
    );
    final res = await showDialog<({String roleId, String permCode})>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Assign Permission to Role'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              controller: roleIdCtrl,
              label: 'Role ID',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: permCtrl,
              label: 'Permission Code',
              hint: 'kyc:rules:manage',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          AppButton(
            label: 'Assign',
            expand: false,
            height: 40,
            onPressed: () => Navigator.of(ctx).pop((
              roleId: roleIdCtrl.text.trim(),
              permCode: permCtrl.text.trim(),
            )),
          ),
        ],
      ),
    );
    roleIdCtrl.dispose();
    permCtrl.dispose();
    if (res == null || res.roleId.isEmpty || res.permCode.isEmpty || !mounted) {
      return;
    }
    try {
      await context
          .read<AdminGovernanceRepository>()
          .assignPermissionToRole(res.roleId, res.permCode);
      if (mounted) {
        AppFeedback.showSuccess(
          context,
          'Assigned ${res.permCode} to role #${res.roleId}.',
        );
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _addKycDocType() async {
    final res = await showDialog<({String code, String name})>(
      context: context,
      builder: (_) => const _NewKycDocTypeDialog(),
    );
    if (res == null || res.code.isEmpty || res.name.isEmpty || !mounted) return;

    try {
      await context.read<AdminGovernanceRepository>().createKycDocumentType(
            typeCode: res.code,
            typeName: res.name,
          );
      if (!mounted) return;
      await _refreshAll();
      if (mounted) {
        AppFeedback.showSuccess(
          context,
          'KYC Document Type ${res.code} created.',
        );
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _addKycRule() async {
    final docTypes = context.read<AdminGovernanceCubit>().state.kycDocTypes;
    if (docTypes.isEmpty) return;

    final res = await showDialog<
        ({String roleName, String profileType, String docTypeId})>(
      context: context,
      builder: (_) => _NewKycRuleDialog(docTypes: docTypes),
    );
    if (res == null || !mounted) return;

    try {
      await context.read<AdminGovernanceRepository>().upsertKycRule(
            roleName: res.roleName,
            profileType:
                res.profileType.isEmpty ? 'DEFAULT' : res.profileType,
            documentTypeId: res.docTypeId,
          );
      if (!mounted) return;
      await _refreshAll();
      if (mounted) {
        AppFeedback.showSuccess(context, 'Dynamic KYC rule saved.');
      }
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AdminGovernanceCubit>().state;
    final isSuperAdmin = context.watch<AuthBloc>().state.activeRole == 'SUPER_ADMIN';
    final q = state.queueSummary;
    final partners = state.pendingPartners;
    final vehicles = state.pendingVehicles;
    final drivers = state.pendingDrivers;
    final workers = state.pendingWorkers;
    final workersDir = state.workersDirectory;
    final bookings = state.bookings;
    final rules = state.kycRules;
    final permissions = state.permissions;

    return RefreshIndicator(
      onRefresh: _refreshAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          if (state.loading && q == null)
            const LoadingShimmerList(itemCount: 1, itemHeight: 112)
          else if (state.error != null && q == null)
            ErrorRetryView(error: state.error!, onRetry: _refreshAll)
          else if (q != null)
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
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: const Icon(
                            Icons.admin_panel_settings_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        const Expanded(
                          child: Text(
                            'Verification Queues Summary',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _QueueStatPill('Partners', q.pendingPartners),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: _QueueStatPill('Vehicles', q.pendingVehicles),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: _QueueStatPill('Drivers', q.pendingDrivers),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: _QueueStatPill('Workers', q.pendingWorkers),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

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
                          color: c.primary.withValues(alpha: 0.1),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                        ),
                        child: Icon(Icons.bolt_rounded, color: c.primary, size: 18),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Manual Dispatch Override',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _dispatchBookingIdCtrl,
                          label: 'Booking ID to Dispatch',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      AppButton(
                        label: 'Dispatch',
                        icon: Icons.send_rounded,
                        expand: false,
                        onPressed: () async {
                          final id = _dispatchBookingIdCtrl.text.trim();
                          if (id.isEmpty) return;
                          try {
                            await context
                                .read<AdminGovernanceRepository>()
                                .dispatchBooking(id, includeWorkers: true);
                            if (context.mounted) {
                              AppFeedback.showSuccess(
                                context,
                                'Dispatch offers triggered for #$id',
                              );
                            }
                          } catch (e) {
                            if (context.mounted) AppFeedback.showError(context, e);
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.manage_search_rounded, size: 17),
                        label: const Text('Inspect Entity by ID'),
                        onPressed: _openLookupDossierDialog,
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.currency_rupee_rounded, size: 17),
                        label: const Text('Issue Refund'),
                        onPressed: _refundPaymentDialog,
                      ),
                      if (isSuperAdmin) ...[
                        ActionChip(
                          avatar: const Icon(Icons.admin_panel_settings_outlined, size: 17),
                          label: const Text('Assign / Revoke User Role'),
                          onPressed: _manageUserRoleDialog,
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.key_outlined, size: 17),
                          label: const Text('Grant Role Permission'),
                          onPressed: _assignRolePermissionDialog,
                        ),
                      ],
                    ],
                  ),
                  if (bookings.isNotEmpty) ...[
                    const Divider(),
                    Text(
                      'Recent Platform Bookings',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 6),
                    ...bookings.take(5).map(
                          (b) => ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text('${b.bookingNumber} • ${b.bookingType}'),
                            subtitle: Text('#${b.id} • ${b.bookingStatus}'),
                            trailing: (b.bookingStatus == 'REQUESTED' ||
                                    b.bookingStatus == 'SEARCHING_PARTNER')
                                ? TextButton(
                                    onPressed: () async {
                                      try {
                                        await context
                                            .read<AdminGovernanceRepository>()
                                            .dispatchBooking(
                                              b.id,
                                              includeWorkers: true,
                                            );
                                        if (context.mounted) {
                                          AppFeedback.showSuccess(
                                            context,
                                            'Dispatched #${b.id}',
                                          );
                                          await _refreshAll();
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          AppFeedback.showError(context, e);
                                        }
                                      }
                                    },
                                    child: const Text('Dispatch'),
                                  )
                                : StatusBadge(
                                    status: b.bookingStatus,
                                    compact: true,
                                  ),
                          ),
                        ),
                  ],
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Pending Partners',
            icon: Icons.storefront_outlined,
            count: partners.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && partners.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 70)
          else if (partners.isEmpty)
            const AppCard(child: Text('No pending partner applications.'))
          else
            Column(
              children: partners
                  .map(
                    (p) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        onTap: () => _openPartnerDossier(p.id),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: c.primary.withValues(alpha: 0.1),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(Icons.store_outlined, color: c.primary),
                          ),
                          title: Text(p.businessName ?? p.legalName),
                          subtitle: Text('${p.profileType} • Partner #${p.id}'),
                          trailing: Chip(
                            label: const Text('Review'),
                            backgroundColor: c.primary.withValues(alpha: 0.1),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Pending Vehicles',
            icon: Icons.local_shipping_outlined,
            iconColor: c.secondary,
            count: vehicles.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (vehicles.isEmpty)
            const AppCard(child: Text('No pending vehicles.'))
          else
            Column(
              children: vehicles
                  .map(
                    (v) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        onTap: () => _openVehicleDossier(v['id'].toString()),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: c.secondary.withValues(alpha: 0.12),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(
                              Icons.directions_car_rounded,
                              color: c.secondary,
                            ),
                          ),
                          title: Text((v['registrationNumber'] ?? '').toString()),
                          subtitle: Text(
                            'Vehicle #${v['id']} • Docs: ${v['documentCount'] ?? 0}',
                          ),
                          trailing: const Text('Review'),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Pending Drivers',
            icon: Icons.badge_outlined,
            iconColor: c.info,
            count: drivers.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (drivers.isEmpty)
            const AppCard(child: Text('No pending drivers.'))
          else
            Column(
              children: drivers
                  .map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        onTap: () => _openDriverDossier(d['id'].toString()),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: c.info.withValues(alpha: 0.12),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(Icons.person_pin_outlined, color: c.info),
                          ),
                          title: Text(
                            '${d['firstName'] ?? ''} ${d['lastName'] ?? ''}'
                                .trim(),
                          ),
                          subtitle: Text(
                            'Driver #${d['id']} • ${d['submissionStatus'] ?? ''}',
                          ),
                          trailing: const Text('Review'),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Pending Workers',
            icon: Icons.engineering_outlined,
            iconColor: c.accent,
            count: workers.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (workers.isEmpty)
            const AppCard(child: Text('No pending worker applications.'))
          else
            Column(
              children: workers
                  .map(
                    (w) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        onTap: () => _openWorkerDossier(w['id'].toString()),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: c.accent.withValues(alpha: 0.14),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(Icons.handyman_outlined, color: c.accent),
                          ),
                          title: Text(
                            '${w['firstName'] ?? ''} ${w['lastName'] ?? ''}'
                                .trim(),
                          ),
                          subtitle: Text(
                            '${w['workerType'] ?? ''} • ${w['submissionStatus'] ?? ''}',
                          ),
                          trailing: const Text('Review'),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          Row(
            children: [
              Expanded(
                child: SectionHeader(
                  title: 'Dynamic KYC Rules',
                  icon: Icons.rule_folder_outlined,
                  count: rules.length,
                ),
              ),
              TextButton(
                onPressed: _addKycDocType,
                child: const Text('+ Doc Type'),
              ),
              TextButton(onPressed: _addKycRule, child: const Text('+ Rule')),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (rules.isEmpty)
            const AppCard(child: Text('No custom KYC rules configured.'))
          else
            Column(
              children: rules
                  .map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.policy_outlined, color: c.primary),
                          title: Text(
                            '${r.roleName} (${r.profileType}) -> ${r.documentTypeCode}',
                          ),
                          subtitle: Text(
                            '${r.isMandatory ? 'Mandatory' : 'Optional'} • ${r.isActive ? 'Active' : 'Disabled'}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Toggle Mandatory',
                                icon: Icon(
                                  r.isMandatory
                                      ? Icons.toggle_on_rounded
                                      : Icons.toggle_off_outlined,
                                  color: r.isMandatory
                                      ? c.primary
                                      : c.textSecondary,
                                ),
                                onPressed: () async {
                                  try {
                                    await context
                                        .read<AdminGovernanceRepository>()
                                        .updateKycRule(
                                          r.id,
                                          isMandatory: !r.isMandatory,
                                        );
                                    if (context.mounted) await _refreshAll();
                                  } catch (e) {
                                    if (context.mounted) {
                                      AppFeedback.showError(context, e);
                                    }
                                  }
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.delete_outline, color: c.danger),
                                onPressed: () async {
                                  try {
                                    await context
                                        .read<AdminGovernanceRepository>()
                                        .deleteKycRule(r.id);
                                    if (context.mounted) await _refreshAll();
                                  } catch (e) {
                                    if (context.mounted) {
                                      AppFeedback.showError(context, e);
                                    }
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          if (workersDir.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'All Workers Directory',
              icon: Icons.people_alt_outlined,
              count: workersDir.length,
            ),
            const SizedBox(height: AppSpacing.xs),
            ...workersDir.take(10).map(
                  (w) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: AppCard(
                      onTap: () => _openWorkerDossier(w['id'].toString()),
                      child: ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          '${w['firstName'] ?? ''} ${w['lastName'] ?? ''} (#${w['id']})'
                              .trim(),
                        ),
                        subtitle: Text(
                          '${w['workerType'] ?? ''} • ${w['approvalStatus'] ?? ''}',
                        ),
                        trailing: StatusBadge(
                          status: (w['approvalStatus'] ?? 'PENDING').toString(),
                          compact: true,
                        ),
                      ),
                    ),
                  ),
                ),
          ],

          if (permissions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'RBAC Permissions',
              icon: Icons.security_outlined,
              count: permissions.length,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: permissions
                    .map(
                      (perm) => Chip(
                        label: Text(perm.permissionCode),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QueueStatPill extends StatelessWidget {
  const _QueueStatPill(this.label, this.count);

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Column(
        children: [
          Text(
            '$count',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewKycDocTypeDialog extends StatefulWidget {
  const _NewKycDocTypeDialog();

  @override
  State<_NewKycDocTypeDialog> createState() => _NewKycDocTypeDialogState();
}

class _NewKycDocTypeDialogState extends State<_NewKycDocTypeDialog> {
  final _codeCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _codeCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New KYC Document Type'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(
            controller: _codeCtrl,
            label: 'Type Code',
            hint: 'TRADE_LICENSE',
            textCapitalization: TextCapitalization.characters,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppTextField(controller: _nameCtrl, label: 'Display Name'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Create',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop(
            (code: _codeCtrl.text.trim(), name: _nameCtrl.text.trim()),
          ),
        ),
      ],
    );
  }
}

class _NewKycRuleDialog extends StatefulWidget {
  const _NewKycRuleDialog({required this.docTypes});

  final List<KycDocumentTypeModel> docTypes;

  @override
  State<_NewKycRuleDialog> createState() => _NewKycRuleDialogState();
}

class _NewKycRuleDialogState extends State<_NewKycRuleDialog> {
  String _roleName = 'PARTNER';
  late String _docTypeId;
  final _profileTypeCtrl = TextEditingController(text: 'DEFAULT');

  @override
  void initState() {
    super.initState();
    _docTypeId = widget.docTypes.first.id;
  }

  @override
  void dispose() {
    _profileTypeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Dynamic KYC Rule'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _roleName,
            decoration: const InputDecoration(labelText: 'Role Target'),
            items: const [
              DropdownMenuItem(value: 'PARTNER', child: Text('PARTNER')),
              DropdownMenuItem(value: 'WORKER', child: Text('WORKER')),
              DropdownMenuItem(value: 'DRIVER', child: Text('DRIVER')),
              DropdownMenuItem(value: 'VEHICLE', child: Text('VEHICLE')),
            ],
            onChanged: (v) => setState(() => _roleName = v ?? 'PARTNER'),
          ),
          const SizedBox(height: AppSpacing.xs),
          AppTextField(
            controller: _profileTypeCtrl,
            label: 'Profile Type (DEFAULT / BUSINESS / ...)',
          ),
          const SizedBox(height: AppSpacing.xs),
          DropdownButtonFormField<String>(
            initialValue: _docTypeId,
            decoration: const InputDecoration(labelText: 'Document Type'),
            items: widget.docTypes
                .map(
                  (d) => DropdownMenuItem(
                    value: d.id,
                    child: Text('${d.typeCode} - ${d.typeName}'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _docTypeId = v ?? _docTypeId),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Save Rule',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop((
            roleName: _roleName,
            profileType: _profileTypeCtrl.text.trim().toUpperCase(),
            docTypeId: _docTypeId,
          )),
        ),
      ],
    );
  }
}

class _EntityDossierSheet extends StatefulWidget {
  const _EntityDossierSheet({
    required this.title,
    required this.loader,
    required this.docFilePath,
    required this.onVerifyDoc,
    required this.onRejectDoc,
    required this.onApproveEntity,
    required this.onRejectEntity,
    required this.onSuccessRefresh,
    this.onVerifySkill,
    this.onRejectSkill,
    this.onSuspendEntity,
    this.onReactivateEntity,
    this.onTransferVehicle,
  });

  final String title;
  final Future<Map<String, dynamic>> Function() loader;
  final String Function(String docId) docFilePath;
  final Future<void> Function(String docId) onVerifyDoc;
  final Future<void> Function(String docId, String reason) onRejectDoc;
  final Future<void> Function(String skillId)? onVerifySkill;
  final Future<void> Function(String skillId, String reason)? onRejectSkill;
  final Future<void> Function() onApproveEntity;
  final Future<void> Function(String reason) onRejectEntity;
  final Future<void> Function(String reason)? onSuspendEntity;
  final Future<void> Function()? onReactivateEntity;
  final Future<void> Function({
    required String targetPartnerId,
    required String transferReason,
    String? newOwnershipType,
    String? newOwnerName,
  })? onTransferVehicle;
  final VoidCallback onSuccessRefresh;

  @override
  State<_EntityDossierSheet> createState() => _EntityDossierSheetState();
}

class _EntityDossierSheetState extends State<_EntityDossierSheet> {
  late Future<Map<String, dynamic>> _future;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _future = widget.loader();
  }

  void _reload() {
    setState(() {
      _future = widget.loader();
    });
    widget.onSuccessRefresh();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.45,
      maxChildSize: 0.94,
      expand: false,
      builder: (ctx, sc) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.xs,
            ),
            child: Row(
              children: [
                AppBackButton(onPressed: () => Navigator.of(ctx).pop()),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    widget.title,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: FutureBuilder<Map<String, dynamic>>(
              future: _future,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const LoadingShimmerList(itemCount: 3);
                }
                if (snap.hasError) {
                  return ErrorRetryView(
                    error: snap.error!,
                    onRetry: _reload,
                  );
                }
                final d = snap.data ?? const <String, dynamic>{};
                final docs = (d['documents'] as List<dynamic>? ?? const [])
                    .map((e) => Map<String, dynamic>.from(e as Map))
                    .toList();
                final skills = (d['skills'] as List<dynamic>? ?? const [])
                    .map((e) => Map<String, dynamic>.from(e as Map))
                    .toList();

                return ListView(
                  controller: sc,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: [
                    Text(
                      'Documents (${docs.length})',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    if (docs.isEmpty)
                      const AppCard(child: Text('No documents uploaded.'))
                    else
                      ...docs.map((doc) {
                        final docId = (doc['id'] ?? '').toString();
                        final status =
                            (doc['verificationStatus'] ?? 'PENDING').toString();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        (doc['documentType'] ?? '').toString(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                    ),
                                    StatusBadge(status: status, compact: true),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.visibility_outlined,
                                        size: 18,
                                      ),
                                      onPressed: () => BinaryDocPreviewSheet.show(
                                        context,
                                        apiClient: context
                                            .read<CoreServices>()
                                            .apiClient,
                                        endpointPath: widget.docFilePath(docId),
                                        title: (doc['documentType'] ?? 'Document')
                                            .toString(),
                                      ),
                                    ),
                                  ],
                                ),
                                if (status == 'PENDING')
                                  Row(
                                    children: [
                                      TextButton(
                                        onPressed: _busy
                                            ? null
                                            : () async {
                                                final r = await AppFeedback
                                                    .showReasonBottomSheet(
                                                  context,
                                                  title: 'Reject Document',
                                                  subtitle:
                                                      'Reason for rejection',
                                                );
                                                if (r == null) return;
                                                setState(() => _busy = true);
                                                try {
                                                  await widget.onRejectDoc(
                                                      docId, r);
                                                  _reload();
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    AppFeedback.showError(
                                                      context,
                                                      e,
                                                    );
                                                  }
                                                } finally {
                                                  if (mounted) {
                                                    setState(() => _busy = false);
                                                  }
                                                }
                                              },
                                        child: Text(
                                          'Reject',
                                          style: TextStyle(color: c.danger),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: _busy
                                            ? null
                                            : () async {
                                                setState(() => _busy = true);
                                                try {
                                                  await widget.onVerifyDoc(
                                                      docId);
                                                  _reload();
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    AppFeedback.showError(
                                                      context,
                                                      e,
                                                    );
                                                  }
                                                } finally {
                                                  if (mounted) {
                                                    setState(() => _busy = false);
                                                  }
                                                }
                                              },
                                        child: Text(
                                          'Verify Doc',
                                          style: TextStyle(color: c.success),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        );
                      }),
                    if (skills.isNotEmpty && widget.onVerifySkill != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Skills (${skills.length})',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ...skills.map((s) {
                        final sid = (s['id'] ?? '').toString();
                        final status =
                            (s['verificationStatus'] ?? 'PENDING').toString();
                        return AppCard(
                          margin: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              (s['categoryName'] ?? s['categoryCode'] ?? sid)
                                  .toString(),
                            ),
                            trailing: status == 'PENDING'
                                ? Wrap(
                                    spacing: 4,
                                    children: [
                                      if (widget.onRejectSkill != null)
                                        TextButton(
                                          onPressed: _busy
                                              ? null
                                              : () async {
                                                  final r = await AppFeedback
                                                      .showReasonBottomSheet(
                                                    context,
                                                    title: 'Reject Skill',
                                                    subtitle: 'Reason',
                                                  );
                                                  if (r == null) return;
                                                  setState(() => _busy = true);
                                                  try {
                                                    await widget.onRejectSkill!(
                                                      sid,
                                                      r,
                                                    );
                                                    _reload();
                                                  } catch (e) {
                                                    if (context.mounted) {
                                                      AppFeedback.showError(
                                                        context,
                                                        e,
                                                      );
                                                    }
                                                  } finally {
                                                    if (mounted) {
                                                      setState(() => _busy = false);
                                                    }
                                                  }
                                                },
                                          child: Text(
                                            'Reject',
                                            style: TextStyle(color: c.danger),
                                          ),
                                        ),
                                      TextButton(
                                        onPressed: _busy
                                            ? null
                                            : () async {
                                                setState(() => _busy = true);
                                                try {
                                                  await widget.onVerifySkill!(sid);
                                                  _reload();
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    AppFeedback.showError(
                                                      context,
                                                      e,
                                                    );
                                                  }
                                                } finally {
                                                  if (mounted) {
                                                    setState(() => _busy = false);
                                                  }
                                                }
                                              },
                                        child: const Text('Verify'),
                                      ),
                                    ],
                                  )
                                : StatusBadge(status: status, compact: true),
                          ),
                        );
                      }),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: 'Reject',
                            variant: AppButtonVariant.danger,
                            isLoading: _busy,
                            onPressed: () async {
                              final r = await AppFeedback.showReasonBottomSheet(
                                context,
                                title: 'Reject Application',
                                subtitle: 'Mandatory rejection reason',
                                minLength: 5,
                              );
                              if (r == null) return;
                              setState(() => _busy = true);
                              try {
                                await widget.onRejectEntity(r);
                                widget.onSuccessRefresh();
                                if (ctx.mounted) {
                                  Navigator.of(ctx).pop();
                                  AppFeedback.showSuccess(
                                    ctx,
                                    'Application rejected.',
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              } finally {
                                if (mounted) setState(() => _busy = false);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: AppButton(
                            label: 'Approve',
                            variant: AppButtonVariant.success,
                            isLoading: _busy,
                            onPressed: () async {
                              setState(() => _busy = true);
                              try {
                                await widget.onApproveEntity();
                                widget.onSuccessRefresh();
                                if (ctx.mounted) {
                                  Navigator.of(ctx).pop();
                                  AppFeedback.showSuccess(
                                    ctx,
                                    'Approved successfully!',
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              } finally {
                                if (mounted) setState(() => _busy = false);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    if (widget.onSuspendEntity != null ||
                        widget.onReactivateEntity != null ||
                        widget.onTransferVehicle != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        children: [
                          if (widget.onSuspendEntity != null)
                            AppButton(
                              label: 'Suspend',
                              variant: AppButtonVariant.danger,
                              expand: false,
                              height: 38,
                              isLoading: _busy,
                              onPressed: () async {
                                final r =
                                    await AppFeedback.showReasonBottomSheet(
                                  context,
                                  title: 'Suspend Entity',
                                  subtitle: 'Mandatory audit suspension reason',
                                  minLength: 5,
                                );
                                if (r == null) return;
                                setState(() => _busy = true);
                                try {
                                  await widget.onSuspendEntity!(r);
                                  widget.onSuccessRefresh();
                                  if (ctx.mounted) {
                                    Navigator.of(ctx).pop();
                                    AppFeedback.showSuccess(
                                      ctx,
                                      'Entity suspended.',
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                } finally {
                                  if (mounted) setState(() => _busy = false);
                                }
                              },
                            ),
                          if (widget.onReactivateEntity != null)
                            AppButton(
                              label: 'Reactivate',
                              variant: AppButtonVariant.secondary,
                              expand: false,
                              height: 38,
                              isLoading: _busy,
                              onPressed: () async {
                                setState(() => _busy = true);
                                try {
                                  await widget.onReactivateEntity!();
                                  widget.onSuccessRefresh();
                                  if (ctx.mounted) {
                                    Navigator.of(ctx).pop();
                                    AppFeedback.showSuccess(
                                      ctx,
                                      'Entity reactivated.',
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                } finally {
                                  if (mounted) setState(() => _busy = false);
                                }
                              },
                            ),
                          if (widget.onTransferVehicle != null)
                            AppButton(
                              label: 'Transfer Ownership',
                              variant: AppButtonVariant.outline,
                              expand: false,
                              height: 38,
                              isLoading: _busy,
                              onPressed: () async {
                                final pCtrl = TextEditingController();
                                final rCtrl = TextEditingController();
                                final t = await showDialog<
                                    ({String partnerId, String reason})>(
                                  context: context,
                                  builder: (dCtx) => AlertDialog(
                                    title:
                                        const Text('Transfer Vehicle Ownership'),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        AppTextField(
                                          controller: pCtrl,
                                          label: 'Target Partner ID',
                                          keyboardType: TextInputType.number,
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        AppTextField(
                                          controller: rCtrl,
                                          label: 'Transfer Reason (min 5 chars)',
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dCtx).pop(),
                                        child: const Text('Cancel'),
                                      ),
                                      AppButton(
                                        label: 'Transfer',
                                        expand: false,
                                        height: 38,
                                        onPressed: () => Navigator.of(dCtx).pop(
                                          (
                                            partnerId: pCtrl.text.trim(),
                                            reason: rCtrl.text.trim(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                                pCtrl.dispose();
                                rCtrl.dispose();
                                if (t == null || t.partnerId.isEmpty) return;
                                setState(() => _busy = true);
                                try {
                                  await widget.onTransferVehicle!(
                                    targetPartnerId: t.partnerId,
                                    transferReason: t.reason,
                                  );
                                  widget.onSuccessRefresh();
                                  if (ctx.mounted) {
                                    Navigator.of(ctx).pop();
                                    AppFeedback.showSuccess(
                                      ctx,
                                      'Vehicle ownership transferred.',
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                } finally {
                                  if (mounted) setState(() => _busy = false);
                                }
                              },
                            ),
                        ],
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
