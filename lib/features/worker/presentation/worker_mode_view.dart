import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/bloc/vendor_cubits.dart';
import '../../shared/models/vendor_models.dart';
import '../../shared/presentation/binary_doc_viewer.dart';
import '../../shared/presentation/file_picker_helper.dart';
import '../data/worker_repository.dart';

class WorkerModeView extends StatelessWidget {
  const WorkerModeView({super.key});

  Future<void> _editWorkerProfile(
    BuildContext context,
    WorkerProfileModel w,
  ) async {
    final cities = context.read<VendorWorkspaceCubit>().state.cities;
    final res = await showDialog<_WorkerProfileResult>(
      context: context,
      builder: (_) => _WorkerProfileDialog(worker: w, cities: cities),
    );
    if (res == null || !context.mounted) return;
    try {
      await context.read<WorkerRepository>().updateProfile(
            firstName: res.fn,
            lastName: res.ln,
            dateOfBirth: res.dob,
            gender: res.gender,
            bio: res.bio,
            experienceYears: res.experienceYears,
            workerType: res.type,
            primaryCityId: res.cityId,
          );
      if (context.mounted) await context.read<WorkerHubCubit>().loadAll();
      if (context.mounted) AppFeedback.showSuccess(context, 'Worker profile updated.');
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _uploadWorkerDoc(BuildContext context) async {
    final res = await showDialog<
        ({String docType, String docNumber, String expiry})>(
      context: context,
      builder: (_) => const _WorkerDocUploadDialog(),
    );
    if (res == null || !context.mounted) return;

    final picked = await pickDocumentMultipart();
    if (picked == null || !context.mounted) return;
    try {
      await context.read<WorkerRepository>().uploadDocument(
            documentType: res.docType,
            documentNumber: res.docNumber.isEmpty ? null : res.docNumber,
            expiryDate: res.expiry.isEmpty ? null : res.expiry,
            file: picked.file,
          );
      if (context.mounted) await context.read<WorkerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, '${res.docType} uploaded.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _replaceWorkerDoc(
    BuildContext context,
    WorkerDocumentModel doc,
  ) async {
    final picked = await pickDocumentMultipart();
    if (picked == null || !context.mounted) return;
    try {
      await context.read<WorkerRepository>().replaceDocument(
            docId: doc.id,
            documentType: doc.documentType,
            expiryDate: doc.expiryDate,
            file: picked.file,
          );
      if (context.mounted) await context.read<WorkerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, '${doc.documentType} replaced.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _addSkill(BuildContext context) async {
    final cats = context.read<VendorWorkspaceCubit>().state.categories;
    if (cats.isEmpty) return;
    final selectedId = await showDialog<String>(
      context: context,
      builder: (_) => _AddWorkerSkillDialog(categories: cats),
    );
    if (selectedId == null || !context.mounted) return;
    try {
      await context.read<WorkerRepository>().addSkill(
            serviceCategoryId: selectedId,
          );
      if (context.mounted) await context.read<WorkerHubCubit>().loadAll();
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<WorkerHubCubit>().state;
    final w = state.profile;
    final avail = state.availability;
    final docs = state.documents;
    final skills = state.skills;
    final offers = state.offers;
    final bookings = state.bookings;
    final invs =
        state.invitations.where((i) => i.invitationStatus == 'PENDING').toList();
    final affs = state.affiliations;
    final affHistory = state.affiliationHistory;

    return RefreshIndicator(
      onRefresh: () => context.read<WorkerHubCubit>().loadAll(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          if (state.loading && w == null)
            const LoadingShimmerList(itemCount: 1, itemHeight: 120)
          else if (state.error != null && w == null)
            ErrorRetryView(
              error: state.error!,
              onRetry: () => context.read<WorkerHubCubit>().loadAll(),
            )
          else if (w != null)
            StaggeredEntrance(
              index: 0,
              child: AppCard(
                gradient: w.approvalStatus == 'APPROVED'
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
                            color: w.approvalStatus == 'APPROVED'
                                ? Colors.white.withValues(alpha: 0.2)
                                : c.accent.withValues(alpha: 0.14),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Icon(
                            Icons.engineering_rounded,
                            color: w.approvalStatus == 'APPROVED'
                                ? Colors.white
                                : c.accent,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${w.firstName} ${w.lastName ?? ''}'.trim(),
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: w.approvalStatus == 'APPROVED'
                                          ? Colors.white
                                          : null,
                                    ),
                              ),
                              Text(
                                '${w.workerType} • Submission: ${w.submissionStatus} • City: ${w.primaryCityName ?? 'Unset'}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: w.approvalStatus == 'APPROVED'
                                          ? Colors.white.withValues(alpha: 0.86)
                                          : c.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          status: w.approvalStatus,
                          onGradient: w.approvalStatus == 'APPROVED',
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      children: [
                        if (w.approvalStatus != 'APPROVED')
                          AppButton(
                            label: 'Edit Profile',
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.outline,
                            expand: false,
                            height: 38,
                            onPressed: () => _editWorkerProfile(context, w),
                          ),
                        if (w.submissionStatus == 'DRAFT')
                          AppButton(
                            label: 'Submit KYC',
                            icon: Icons.send_rounded,
                            expand: false,
                            height: 38,
                            onPressed: () async {
                              try {
                                await context
                                    .read<WorkerRepository>()
                                    .submitApplication();
                                if (context.mounted) {
                                  await context
                                      .read<WorkerHubCubit>()
                                      .loadAll();
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  AppFeedback.showError(context, e);
                                }
                              }
                            },
                          ),
                        if (w.approvalStatus == 'REJECTED')
                          AppButton(
                            label: 'Resubmit KYC',
                            icon: Icons.refresh_rounded,
                            expand: false,
                            height: 38,
                            onPressed: () async {
                              try {
                                await context
                                    .read<WorkerRepository>()
                                    .resubmitApplication();
                                if (context.mounted) {
                                  await context
                                      .read<WorkerHubCubit>()
                                      .loadAll();
                                  if (context.mounted) {
                                    AppFeedback.showSuccess(
                                      context,
                                      'Application resubmitted for review.',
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
                    ),
                    if (w.approvalStatus == 'APPROVED') ...[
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
                                'Independent Duty Status',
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
                                      .read<WorkerRepository>()
                                      .sendHeartbeat();
                                  if (context.mounted) {
                                    await context
                                        .read<WorkerHubCubit>()
                                        .loadAll();
                                    if (context.mounted) {
                                      AppFeedback.showSuccess(
                                        context,
                                        'Availability heartbeat sent.',
                                      );
                                    }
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
                              value: avail?.isOnline ?? false,
                              onChanged: (next) async {
                                try {
                                  await context
                                      .read<WorkerRepository>()
                                      .updateDutyStatus(isOnline: next);
                                  if (context.mounted) {
                                    await context
                                        .read<WorkerHubCubit>()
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
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Direct Dispatch Offers',
            icon: Icons.bolt_rounded,
            iconColor: c.accent,
            count: offers.length,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && offers.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 72)
          else if (offers.isEmpty)
            const AppCard(child: Text('No direct worker offers right now.'))
          else
            Column(
              children: offers
                  .map(
                    (o) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        borderColor: c.primary,
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text('${o.bookingNumber} • ${o.bookingType}'),
                          subtitle: Text(AppFormatters.dateTime(o.scheduledAt)),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              TextButton(
                                onPressed: () async {
                                  try {
                                    await context
                                        .read<WorkerRepository>()
                                        .rejectWorkerOffer(o.assignmentId);
                                    if (context.mounted) {
                                      await context
                                          .read<WorkerHubCubit>()
                                          .loadAll();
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
                                        .read<WorkerRepository>()
                                        .acceptWorkerOffer(o.assignmentId);
                                    if (!context.mounted) return;
                                    await context
                                        .read<WorkerHubCubit>()
                                        .loadAll();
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
                  )
                  .toList(),
            ),

          if (bookings.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'My Assigned Jobs',
              icon: Icons.work_outline_rounded,
              count: bookings.length,
            ),
            const SizedBox(height: AppSpacing.xs),
            ...bookings.map((b) {
              final next = b.bookingStatus == 'ACCEPTED'
                  ? 'PARTNER_ON_THE_WAY'
                  : b.bookingStatus == 'PARTNER_ON_THE_WAY'
                      ? 'ARRIVED'
                      : b.bookingStatus == 'ARRIVED'
                          ? 'IN_PROGRESS'
                          : b.bookingStatus == 'IN_PROGRESS'
                              ? 'COMPLETED'
                              : null;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: AppCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('${b.bookingNumber} • ${b.bookingStatus}'),
                      ),
                      if (next != null)
                        AppButton(
                          label: AppFormatters.humanStatus(next),
                          expand: false,
                          height: 36,
                          onPressed: () async {
                            try {
                              await context
                                  .read<WorkerRepository>()
                                  .transitionBookingStatus(b.id, next);
                              if (context.mounted) {
                                await context
                                    .read<WorkerHubCubit>()
                                    .refreshOffersAndBookings();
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
                ),
              );
            }),
          ],

          const SizedBox(height: AppSpacing.lg),

          Row(
            children: [
              Expanded(
                child: SectionHeader(
                  title: 'Skills & Documents',
                  icon: Icons.verified_outlined,
                  iconColor: c.secondary,
                  count: docs.length,
                ),
              ),
              TextButton(
                onPressed: () => _addSkill(context),
                child: const Text('+ Skill'),
              ),
              TextButton(
                onPressed: () => _uploadWorkerDoc(context),
                child: const Text('+ Doc'),
              ),
            ],
          ),
          if (skills.isNotEmpty) ...[
            AppCard(
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: skills
                    .map(
                      (s) => Chip(
                        label: Text(
                          s.serviceCategoryName ??
                              s.categoryName ??
                              s.serviceCategoryId,
                        ),
                        onDeleted: s.verificationStatus != 'VERIFIED'
                            ? () async {
                                try {
                                  await context
                                      .read<WorkerRepository>()
                                      .removeSkill(s.id);
                                  if (context.mounted) {
                                    await context
                                        .read<WorkerHubCubit>()
                                        .loadAll();
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    AppFeedback.showError(context, e);
                                  }
                                }
                              }
                            : null,
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          if (state.loading && docs.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 60)
          else
            Column(
              children: docs
                  .map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.description_outlined, color: c.primary),
                          title: Text(d.documentType),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              StatusBadge(
                                status: d.verificationStatus,
                                compact: true,
                              ),
                              IconButton(
                                tooltip: 'Replace File',
                                icon: const Icon(Icons.upload_outlined, size: 18),
                                onPressed: () => _replaceWorkerDoc(context, d),
                              ),
                              IconButton(
                                tooltip: 'View File',
                                icon: const Icon(Icons.visibility_outlined, size: 18),
                                onPressed: () => BinaryDocPreviewSheet.show(
                                  context,
                                  apiClient:
                                      context.read<CoreServices>().apiClient,
                                  endpointPath:
                                      ApiPaths.workerDocumentFile(d.id),
                                  title: d.documentType,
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
            title: 'Partner Invitations & Affiliations',
            icon: Icons.handshake_outlined,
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
                    'Invite from ${i.partnerBusinessName ?? i.partnerId}',
                  ),
                  trailing: Wrap(
                    spacing: 4,
                    children: [
                      TextButton(
                        onPressed: () async {
                          try {
                            await context
                                .read<WorkerRepository>()
                                .rejectInvitation(i.id);
                            if (context.mounted) {
                              await context.read<WorkerHubCubit>().loadAll();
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
                                .read<WorkerRepository>()
                                .acceptInvitation(i.id);
                            if (context.mounted) {
                              await context.read<WorkerHubCubit>().loadAll();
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
          ...affs.map(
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
                    'Affiliated ${AppFormatters.dateOnly(a.affiliatedAt)}',
                  ),
                  trailing: TextButton(
                    onPressed: () async {
                      final reason = await AppFeedback.showReasonBottomSheet(
                        context,
                        title: 'Leave Partner Affiliation',
                        subtitle: 'Enter reason',
                      );
                      if (reason == null || !context.mounted) return;
                      try {
                        await context
                            .read<WorkerRepository>()
                            .terminateAffiliation(a.id, reason);
                        if (context.mounted) {
                          await context.read<WorkerHubCubit>().loadAll();
                        }
                      } catch (e) {
                        if (context.mounted) {
                          AppFeedback.showError(context, e);
                        }
                      }
                    },
                    child: Text('Leave', style: TextStyle(color: c.danger)),
                  ),
                ),
              ),
            ),
          ),
          if (affHistory.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            SectionHeader(
              title: 'Affiliation History',
              icon: Icons.history_rounded,
              count: affHistory.length,
            ),
            const SizedBox(height: AppSpacing.xs),
            ...affHistory.map(
              (h) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: AppCard(
                  child: ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(h.partnerBusinessName ?? 'Partner #${h.partnerId}'),
                    subtitle: Text(
                      '${h.affiliationStatus} • ${AppFormatters.dateOnly(h.affiliatedAt)}'
                      '${h.terminatedAt != null ? ' -> ${AppFormatters.dateOnly(h.terminatedAt!)}' : ''}',
                    ),
                    trailing: StatusBadge(status: h.affiliationStatus, compact: true),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WorkerProfileResult {
  const _WorkerProfileResult({
    required this.fn,
    required this.ln,
    required this.dob,
    required this.gender,
    required this.bio,
    required this.experienceYears,
    required this.type,
    required this.cityId,
  });

  final String fn;
  final String ln;
  final String dob;
  final String gender;
  final String bio;
  final int experienceYears;
  final String type;
  final String? cityId;
}

class _WorkerProfileDialog extends StatefulWidget {
  const _WorkerProfileDialog({required this.worker, required this.cities});

  final WorkerProfileModel worker;
  final List<CityModel> cities;

  @override
  State<_WorkerProfileDialog> createState() => _WorkerProfileDialogState();
}

class _WorkerProfileDialogState extends State<_WorkerProfileDialog> {
  late final TextEditingController _fnCtrl;
  late final TextEditingController _lnCtrl;
  late final TextEditingController _dobCtrl;
  late final TextEditingController _bioCtrl;
  late final TextEditingController _expCtrl;
  late String _gender;
  late String _type;
  String? _cityId;

  @override
  void initState() {
    super.initState();
    final w = widget.worker;
    _fnCtrl = TextEditingController(text: w.firstName);
    _lnCtrl = TextEditingController(text: w.lastName ?? '');
    _dobCtrl = TextEditingController(text: w.dateOfBirth ?? '1995-04-10');
    _bioCtrl = TextEditingController(text: w.bio ?? '');
    _expCtrl = TextEditingController(text: w.experienceYears.toString());
    _gender = w.gender ?? 'MALE';
    _type = w.workerType;
    _cityId =
        w.primaryCityId ?? (widget.cities.isNotEmpty ? widget.cities.first.id : null);
  }

  @override
  void dispose() {
    _fnCtrl.dispose();
    _lnCtrl.dispose();
    _dobCtrl.dispose();
    _bioCtrl.dispose();
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Update Worker Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(controller: _fnCtrl, label: 'First Name'),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _lnCtrl, label: 'Last Name'),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _dobCtrl, label: 'DOB (YYYY-MM-DD)'),
            const SizedBox(height: AppSpacing.xs),
            DropdownButtonFormField<String>(
              initialValue: _gender,
              decoration: const InputDecoration(labelText: 'Gender'),
              items: const [
                DropdownMenuItem(value: 'MALE', child: Text('Male')),
                DropdownMenuItem(value: 'FEMALE', child: Text('Female')),
                DropdownMenuItem(value: 'OTHER', child: Text('Other')),
              ],
              onChanged: (v) => setState(() => _gender = v ?? _gender),
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: _expCtrl,
              label: 'Experience Years',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.xs),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Worker Category'),
              items: const [
                DropdownMenuItem(value: 'HELPER', child: Text('Helper / Mover')),
                DropdownMenuItem(value: 'TECHNICIAN', child: Text('Technician')),
                DropdownMenuItem(value: 'SPECIALIST', child: Text('Specialist')),
              ],
              onChanged: (v) => setState(() => _type = v ?? _type),
            ),
            if (widget.cities.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                initialValue: _cityId,
                decoration: const InputDecoration(labelText: 'Primary City'),
                items: widget.cities
                    .map(
                      (ct) => DropdownMenuItem(
                        value: ct.id,
                        child: Text(ct.cityName),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _cityId = v),
              ),
            ],
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: _bioCtrl,
              label: 'Bio (Optional)',
              maxLines: 2,
            ),
          ],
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
          onPressed: () => Navigator.of(context).pop(
            _WorkerProfileResult(
              fn: _fnCtrl.text.trim(),
              ln: _lnCtrl.text.trim(),
              dob: _dobCtrl.text.trim(),
              gender: _gender,
              bio: _bioCtrl.text.trim(),
              experienceYears: int.tryParse(_expCtrl.text.trim()) ?? 0,
              type: _type,
              cityId: _cityId,
            ),
          ),
        ),
      ],
    );
  }
}

class _WorkerDocUploadDialog extends StatefulWidget {
  const _WorkerDocUploadDialog();

  @override
  State<_WorkerDocUploadDialog> createState() => _WorkerDocUploadDialogState();
}

class _WorkerDocUploadDialogState extends State<_WorkerDocUploadDialog> {
  String _docType = 'IDENTITY_PROOF';
  final _numCtrl = TextEditingController();
  final _expCtrl = TextEditingController();

  @override
  void dispose() {
    _numCtrl.dispose();
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Upload Worker Document'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _docType,
              decoration: const InputDecoration(labelText: 'Document Type'),
              items: const [
                DropdownMenuItem(
                  value: 'IDENTITY_PROOF',
                  child: Text('Identity Proof'),
                ),
                DropdownMenuItem(value: 'PROFILE_PHOTO', child: Text('Profile Photo')),
                DropdownMenuItem(
                  value: 'SKILL_CERTIFICATE',
                  child: Text('Skill Certificate'),
                ),
                DropdownMenuItem(
                  value: 'POLICE_VERIFICATION',
                  child: Text('Police Verification'),
                ),
                DropdownMenuItem(value: 'ADDRESS_PROOF', child: Text('Address Proof')),
                DropdownMenuItem(
                  value: 'MEDICAL_FITNESS',
                  child: Text('Medical Fitness'),
                ),
                DropdownMenuItem(value: 'OTHER', child: Text('Other Document')),
              ],
              onChanged: (v) => setState(() => _docType = v ?? _docType),
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: _numCtrl,
              label: 'Document Number (Optional)',
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: _expCtrl,
              label: 'Expiry Date (YYYY-MM-DD, optional)',
            ),
          ],
        ),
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
          onPressed: () => Navigator.of(context).pop((
            docType: _docType,
            docNumber: _numCtrl.text.trim(),
            expiry: _expCtrl.text.trim(),
          )),
        ),
      ],
    );
  }
}

class _AddWorkerSkillDialog extends StatefulWidget {
  const _AddWorkerSkillDialog({required this.categories});

  final List<ServiceCategoryModel> categories;

  @override
  State<_AddWorkerSkillDialog> createState() => _AddWorkerSkillDialogState();
}

class _AddWorkerSkillDialogState extends State<_AddWorkerSkillDialog> {
  late String _selectedId;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.categories.first.id;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Worker Skill'),
      content: DropdownButtonFormField<String>(
        initialValue: _selectedId,
        items: widget.categories
            .map((c) => DropdownMenuItem(value: c.id, child: Text(c.categoryName)))
            .toList(),
        onChanged: (v) => setState(() => _selectedId = v ?? _selectedId),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Add',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop(_selectedId),
        ),
      ],
    );
  }
}
