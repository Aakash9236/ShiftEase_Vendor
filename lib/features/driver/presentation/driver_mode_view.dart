import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/bloc/vendor_cubits.dart';
import '../../shared/models/vendor_models.dart';
import '../../shared/presentation/binary_doc_viewer.dart';
import '../../shared/presentation/file_picker_helper.dart';
import '../data/driver_repository.dart';

class DriverModeView extends StatefulWidget {
  const DriverModeView({super.key});

  @override
  State<DriverModeView> createState() => _DriverModeViewState();
}

class _DriverModeViewState extends State<DriverModeView> {
  bool _isOnline = false;
  bool _toggling = false;

  Future<void> _editProfile(DriverProfileModel d) async {
    final res = await showDialog<_DriverProfileFormResult>(
      context: context,
      builder: (_) => _DriverProfileDialog(driver: d),
    );
    if (res == null || !mounted) return;
    try {
      await context.read<DriverRepository>().updateProfile(
            firstName: res.fn,
            lastName: res.ln,
            dateOfBirth: res.dob,
            gender: res.gender,
            bio: res.bio,
            experienceYears: res.experienceYears,
            licenceNumber: res.lic,
            licenceClasses: res.classes,
            licenceExpiryDate: res.exp,
            issuingAuthority: res.issuingAuthority,
          );
      if (!mounted) return;
      await context.read<DriverHubCubit>().loadAll();
      if (mounted) AppFeedback.showSuccess(context, 'Driver profile updated.');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _uploadDoc() async {
    final res = await showDialog<({String docType, String expiry})>(
      context: context,
      builder: (_) => const _DriverDocUploadDialog(),
    );
    if (res == null || !mounted) return;

    final picked = await pickDocumentMultipart();
    if (picked == null || !mounted) return;
    try {
      await context.read<DriverRepository>().uploadDocument(
            documentType: res.docType,
            expiryDate: res.expiry.isEmpty ? null : res.expiry,
            file: picked.file,
          );
      if (!mounted) return;
      await context.read<DriverHubCubit>().loadAll();
      if (mounted) AppFeedback.showSuccess(context, '${res.docType} uploaded.');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<DriverHubCubit>().state;
    final d = state.profile;
    final docs = state.documents;
    final invs = state.invitations.where((i) => i.invitationStatus == 'PENDING').toList();
    final affs = state.affiliations;
    final shifts = state.assignments;

    return RefreshIndicator(
      onRefresh: () => context.read<DriverHubCubit>().loadAll(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          if (state.loading && d == null)
            const LoadingShimmerList(itemCount: 1, itemHeight: 128)
          else if (state.error != null && d == null)
            ErrorRetryView(
              error: state.error!,
              onRetry: () => context.read<DriverHubCubit>().loadAll(),
            )
          else if (d != null)
            StaggeredEntrance(
              index: 0,
              child: AppCard(
                gradient: d.approvalStatus == 'APPROVED'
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
                            color: d.approvalStatus == 'APPROVED'
                                ? Colors.white.withValues(alpha: 0.2)
                                : c.secondary.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Icon(
                            Icons.local_shipping_rounded,
                            color: d.approvalStatus == 'APPROVED'
                                ? Colors.white
                                : c.secondary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${d.firstName} ${d.lastName ?? ''}'.trim(),
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: d.approvalStatus == 'APPROVED'
                                          ? Colors.white
                                          : null,
                                    ),
                              ),
                              Text(
                                'Submission: ${d.submissionStatus} â€¢ Licence: ${d.licenceNumber ?? 'Unset'} (${d.licenceClasses.join(', ')})',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: d.approvalStatus == 'APPROVED'
                                          ? Colors.white.withValues(alpha: 0.86)
                                          : c.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          status: d.approvalStatus,
                          onGradient: d.approvalStatus == 'APPROVED',
                        ),
                      ],
                    ),
                    if (d.rejectionReason != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        d.rejectionReason!,
                        style: TextStyle(color: c.danger, fontSize: 13),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        if (d.approvalStatus != 'APPROVED')
                          AppButton(
                            label: 'Edit Profile',
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.outline,
                            expand: false,
                            height: 38,
                            onPressed: () => _editProfile(d),
                          ),
                        if (d.submissionStatus == 'DRAFT')
                          AppButton(
                            label: 'Submit KYC',
                            icon: Icons.send_rounded,
                            expand: false,
                            height: 38,
                            onPressed: () async {
                              try {
                                await context
                                    .read<DriverRepository>()
                                    .submitApplication();
                                if (!context.mounted) return;
                                await context.read<DriverHubCubit>().loadAll();
                                if (context.mounted) {
                                  AppFeedback.showSuccess(
                                    context,
                                    'Driver application submitted.',
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              }
                            },
                          ),
                        if (d.approvalStatus == 'REJECTED')
                          AppButton(
                            label: 'Resubmit',
                            icon: Icons.refresh_rounded,
                            expand: false,
                            height: 38,
                            onPressed: () async {
                              try {
                                await context
                                    .read<DriverRepository>()
                                    .resubmitApplication();
                                if (context.mounted) {
                                  await context.read<DriverHubCubit>().loadAll();
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              }
                            },
                          ),
                      ],
                    ),
                    if (d.approvalStatus == 'APPROVED') ...[
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Driver Duty Status',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () async {
                                try {
                                  await context
                                      .read<DriverRepository>()
                                      .sendHeartbeat();
                                  if (context.mounted) {
                                    AppFeedback.showSuccess(
                                      context,
                                      'Heartbeat sent.',
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                }
                              },
                              icon: const Icon(Icons.favorite_border, size: 16),
                              label: const Text('Heartbeat'),
                            ),
                            Switch(
                              value: _isOnline,
                              onChanged: _toggling
                                  ? null
                                  : (val) async {
                                      setState(() => _toggling = true);
                                      try {
                                        final st = await context
                                            .read<DriverRepository>()
                                            .updateDutyStatus(val);
                                        if (mounted) {
                                          setState(() => _isOnline = st.isOnline);
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          AppFeedback.showError(context, e);
                                        }
                                      } finally {
                                        if (mounted) {
                                          setState(() => _toggling = false);
                                        }
                                      }
                                    },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Driver KYC Documents',
            icon: Icons.badge_outlined,
            count: docs.length,
            actionLabel: 'Upload',
            onAction: _uploadDoc,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && docs.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 68)
          else if (docs.isEmpty)
            AppCard(
              child: EmptyStateView(
                icon: Icons.upload_file_outlined,
                title: 'No Driver Documents Yet',
                subtitle: 'Upload your Driving Licence and Profile Photo.',
                actionLabel: 'Upload',
                onAction: _uploadDoc,
              ),
            )
          else
            Column(
              children: docs
                  .map(
                    (doc) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: c.primary.withValues(alpha: 0.1),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(
                              Icons.assignment_ind_outlined,
                              color: c.primary,
                              size: 20,
                            ),
                          ),
                          title: Text(doc.documentType),
                          subtitle: Text(
                            doc.expiryDate != null
                                ? 'Expires ${doc.expiryDate}'
                                : doc.uploadedAt,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              StatusBadge(
                                status: doc.verificationStatus,
                                compact: true,
                              ),
                              IconButton(
                                icon: const Icon(Icons.visibility_outlined),
                                onPressed: () => BinaryDocPreviewSheet.show(
                                  context,
                                  apiClient:
                                      context.read<CoreServices>().apiClient,
                                  endpointPath:
                                      ApiPaths.driverDocumentFile(doc.id),
                                  title: doc.documentType,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Vehicle Shifts',
            icon: Icons.schedule_rounded,
            iconColor: c.secondary,
            count: shifts.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && shifts.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 74)
          else if (shifts.isEmpty)
            const AppCard(child: Text('No driver shift assignments yet.'))
          else
            Column(
              children: shifts
                  .map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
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
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusSm,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.directions_car_rounded,
                                    color: c.secondary,
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    s.registrationNumber ??
                                        'Vehicle #${s.vehicleId}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall,
                                  ),
                                ),
                                StatusBadge(
                                  status: s.assignmentStatus,
                                  compact: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${s.partnerBusinessName ?? ''} â€¢ ${AppFormatters.dateTime(s.startTime)}',
                            ),
                            if (s.assignmentStatus == 'SCHEDULED') ...[
                              const SizedBox(height: AppSpacing.sm),
                              Row(
                                children: [
                                  Expanded(
                                    child: AppButton(
                                      label: 'Cancel Shift',
                                      variant: AppButtonVariant.outline,
                                      height: 38,
                                      onPressed: () async {
                                        final reason = await AppFeedback
                                            .showReasonBottomSheet(
                                          context,
                                          title: 'Cancel Shift',
                                          subtitle: 'Enter cancellation reason',
                                        );
                                        if (reason == null || !context.mounted) {
                                          return;
                                        }
                                        try {
                                          await context
                                              .read<DriverRepository>()
                                              .cancelShift(s.id, reason);
                                          if (context.mounted) {
                                            await context
                                                .read<DriverHubCubit>()
                                                .loadAll();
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
                                      label: 'Start Shift',
                                      variant: AppButtonVariant.success,
                                      height: 38,
                                      onPressed: () async {
                                        try {
                                          await context
                                              .read<DriverRepository>()
                                              .startShift(
                                                s.id,
                                                confirmVehiclePossession: true,
                                              );
                                          if (!context.mounted) return;
                                          await context
                                              .read<DriverHubCubit>()
                                              .loadAll();
                                          if (context.mounted) {
                                            AppFeedback.showSuccess(
                                              context,
                                              'Shift started!',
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
                            if (s.assignmentStatus == 'ACTIVE') ...[
                              const SizedBox(height: AppSpacing.sm),
                              AppButton(
                                label: 'Complete Shift',
                                variant: AppButtonVariant.secondary,
                                height: 38,
                                onPressed: () async {
                                  try {
                                    await context
                                        .read<DriverRepository>()
                                        .completeShift(s.id);
                                    if (context.mounted) {
                                      await context
                                          .read<DriverHubCubit>()
                                          .loadAll();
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
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Fleet Invitations & Affiliations',
            icon: Icons.handshake_outlined,
            iconColor: c.accent,
            count: affs.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          ...invs.map(
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: AppCard(
                borderColor: c.secondary,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.mail_outline, color: c.secondary),
                  title: Text(
                    'Invite from ${i.partnerName ?? i.partnerBusinessName ?? i.partnerId}',
                  ),
                  subtitle: Text('Expires ${AppFormatters.dateOnly(i.expiresAt)}'),
                  trailing: Wrap(
                    spacing: 4,
                    children: [
                      TextButton(
                        onPressed: () async {
                          try {
                            await context
                                .read<DriverRepository>()
                                .rejectInvitation(i.id);
                            if (context.mounted) {
                              await context.read<DriverHubCubit>().loadAll();
                            }
                          } catch (e) {
                            if (context.mounted) {
                              AppFeedback.showError(context, e);
                            }
                          }
                        },
                        child: const Text('Reject'),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          try {
                            await context
                                .read<DriverRepository>()
                                .acceptInvitation(i.id);
                            if (context.mounted) {
                              await context.read<DriverHubCubit>().loadAll();
                            }
                          } catch (e) {
                            if (context.mounted) {
                              AppFeedback.showError(context, e);
                            }
                          }
                        },
                        child: const Text('Accept'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (state.loading && affs.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 60)
          else if (affs.isEmpty)
            const AppCard(
              child: Text('Not affiliated with any fleet partner yet.'),
            )
          else
            Column(
              children: affs
                  .map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.apartment_rounded, color: c.primary),
                          title: Text(
                            a.partnerBusinessName ?? 'Partner #${a.partnerId}',
                          ),
                          subtitle: Text(
                            'Since ${AppFormatters.dateOnly(a.affiliatedAt)}',
                          ),
                          trailing: TextButton(
                            onPressed: () async {
                              final reason =
                                  await AppFeedback.showReasonBottomSheet(
                                context,
                                title: 'Leave Fleet Partner',
                                subtitle: 'Reason for ending affiliation',
                              );
                              if (reason == null || !context.mounted) return;
                              try {
                                await context
                                    .read<DriverRepository>()
                                    .terminateAffiliation(a.id, reason);
                                if (context.mounted) {
                                  await context.read<DriverHubCubit>().loadAll();
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              }
                            },
                            child: Text(
                              'Leave',
                              style: TextStyle(color: c.danger),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _DriverProfileFormResult {
  const _DriverProfileFormResult({
    required this.fn,
    required this.ln,
    required this.dob,
    required this.gender,
    required this.bio,
    required this.experienceYears,
    required this.lic,
    required this.classes,
    required this.exp,
    required this.issuingAuthority,
  });

  final String fn;
  final String ln;
  final String dob;
  final String gender;
  final String bio;
  final int experienceYears;
  final String lic;
  final List<String> classes;
  final String exp;
  final String issuingAuthority;
}

class _DriverProfileDialog extends StatefulWidget {
  const _DriverProfileDialog({required this.driver});

  final DriverProfileModel driver;

  @override
  State<_DriverProfileDialog> createState() => _DriverProfileDialogState();
}

class _DriverProfileDialogState extends State<_DriverProfileDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fnCtrl;
  late final TextEditingController _lnCtrl;
  late final TextEditingController _dobCtrl;
  late final TextEditingController _bioCtrl;
  late final TextEditingController _expYearsCtrl;
  late final TextEditingController _licCtrl;
  late final TextEditingController _clsCtrl;
  late final TextEditingController _licExpCtrl;
  late final TextEditingController _authCtrl;
  late String _gender;

  @override
  void initState() {
    super.initState();
    final d = widget.driver;
    _fnCtrl = TextEditingController(text: d.firstName);
    _lnCtrl = TextEditingController(text: d.lastName ?? '');
    _dobCtrl = TextEditingController(text: d.dateOfBirth ?? '1994-05-15');
    _gender = d.gender ?? 'MALE';
    _bioCtrl = TextEditingController(text: d.bio ?? '');
    _expYearsCtrl = TextEditingController(text: d.experienceYears.toString());
    _licCtrl = TextEditingController(text: d.licenceNumber ?? '');
    _clsCtrl = TextEditingController(
      text: d.licenceClasses.isNotEmpty
          ? d.licenceClasses.join(',')
          : 'LMV,TRANS',
    );
    _licExpCtrl =
        TextEditingController(text: d.licenceExpiryDate ?? '2032-12-31');
    _authCtrl = TextEditingController(text: d.issuingAuthority ?? '');
  }

  @override
  void dispose() {
    _fnCtrl.dispose();
    _lnCtrl.dispose();
    _dobCtrl.dispose();
    _bioCtrl.dispose();
    _expYearsCtrl.dispose();
    _licCtrl.dispose();
    _clsCtrl.dispose();
    _licExpCtrl.dispose();
    _authCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Update Driver Profile'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: _fnCtrl,
                label: 'First Name',
                validator: (v) =>
                    AppValidators.requiredText(v, label: 'First name', minLength: 2),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(controller: _lnCtrl, label: 'Last Name'),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _dobCtrl,
                label: 'Date of Birth (YYYY-MM-DD)',
                validator: (v) =>
                    AppValidators.isoDate(v, required: true, label: 'DOB'),
              ),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                initialValue: _gender,
                decoration: const InputDecoration(labelText: 'Gender'),
                items: const [
                  DropdownMenuItem(value: 'MALE', child: Text('Male')),
                  DropdownMenuItem(value: 'FEMALE', child: Text('Female')),
                  DropdownMenuItem(value: 'OTHER', child: Text('Other')),
                ],
                onChanged: (v) => setState(() => _gender = v ?? 'MALE'),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _expYearsCtrl,
                label: 'Experience Years',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _licCtrl,
                label: 'Driving Licence Number',
                validator: (v) =>
                    AppValidators.requiredText(v, label: 'Licence No', minLength: 5),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _clsCtrl,
                label: 'Licence Classes (comma separated)',
                hint: 'LMV,TRANS,MCWG',
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _licExpCtrl,
                label: 'Licence Expiry (YYYY-MM-DD)',
                validator: (v) => AppValidators.isoDate(v, label: 'Expiry'),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _authCtrl,
                label: 'Issuing Authority (RTO, Optional)',
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _bioCtrl,
                label: 'Bio (Optional)',
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Save',
          expand: false,
          height: 40,
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            final classes = _clsCtrl.text
                .split(',')
                .map((e) => e.trim().toUpperCase())
                .where((e) => e.isNotEmpty)
                .toList();
            Navigator.of(context).pop(
              _DriverProfileFormResult(
                fn: _fnCtrl.text.trim(),
                ln: _lnCtrl.text.trim(),
                dob: _dobCtrl.text.trim(),
                gender: _gender,
                bio: _bioCtrl.text.trim(),
                experienceYears: int.tryParse(_expYearsCtrl.text.trim()) ?? 0,
                lic: _licCtrl.text.trim(),
                classes: classes,
                exp: _licExpCtrl.text.trim(),
                issuingAuthority: _authCtrl.text.trim(),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _DriverDocUploadDialog extends StatefulWidget {
  const _DriverDocUploadDialog();

  @override
  State<_DriverDocUploadDialog> createState() => _DriverDocUploadDialogState();
}

class _DriverDocUploadDialogState extends State<_DriverDocUploadDialog> {
  String _docType = 'DRIVING_LICENCE';
  final _expCtrl = TextEditingController();

  @override
  void dispose() {
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Upload Driver Document'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _docType,
            decoration: const InputDecoration(labelText: 'Document Type'),
            items: const [
              DropdownMenuItem(
                value: 'DRIVING_LICENCE',
                child: Text('Driving Licence'),
              ),
              DropdownMenuItem(
                value: 'PROFILE_PHOTO',
                child: Text('Profile Photo'),
              ),
              DropdownMenuItem(
                value: 'IDENTITY_PROOF',
                child: Text('Identity Proof'),
              ),
              DropdownMenuItem(
                value: 'POLICE_VERIFICATION',
                child: Text('Police Verification'),
              ),
              DropdownMenuItem(
                value: 'MEDICAL_FITNESS',
                child: Text('Medical Fitness'),
              ),
            ],
            onChanged: (v) => setState(() => _docType = v ?? _docType),
          ),
          const SizedBox(height: AppSpacing.xs),
          AppTextField(
            controller: _expCtrl,
            label: 'Expiry Date (YYYY-MM-DD, optional)',
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Pick File',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop(
            (docType: _docType, expiry: _expCtrl.text.trim()),
          ),
        ),
      ],
    );
  }
}
