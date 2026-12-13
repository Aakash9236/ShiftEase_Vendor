import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/bloc/vendor_cubits.dart';
import '../../shared/models/vendor_models.dart';
import '../../shared/presentation/binary_doc_viewer.dart';
import '../../shared/presentation/file_picker_helper.dart';
import '../data/partner_repository.dart';

class PartnerProfileKycTab extends StatelessWidget {
  const PartnerProfileKycTab({super.key});

  Future<void> _uploadPartnerDoc(BuildContext context) async {
    final chosen = await showDialog<String>(
      context: context,
      builder: (_) => const _PartnerDocTypeDialog(),
    );
    if (chosen == null || chosen.isEmpty || !context.mounted) return;

    final picked = await pickDocumentMultipart();
    if (picked == null || !context.mounted) return;

    try {
      await context.read<PartnerRepository>().uploadDocument(
            documentType: chosen,
            file: picked.file,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(
          context,
          '$chosen uploaded for verification.',
        );
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _addSkillDialog(BuildContext context) async {
    final cats = context.read<VendorWorkspaceCubit>().state.categories;
    if (cats.isEmpty) {
      AppFeedback.showInfo(
        context,
        'Service categories are still loading or empty.',
      );
      return;
    }
    final result = await showDialog<({String categoryId, int exp})>(
      context: context,
      builder: (_) => _AddSkillDialog(categories: cats),
    );
    if (result == null || !context.mounted) return;
    try {
      await context.read<PartnerRepository>().addSkill(
            serviceCategoryId: result.categoryId,
            experienceYears: result.exp,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) AppFeedback.showSuccess(context, 'Skill added.');
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _editProfileDialog(
    BuildContext context,
    PartnerProfileModel profile,
  ) async {
    final res = await showDialog<
        ({
          String legalName,
          String businessName,
          String description,
          int experienceYears,
        })>(
      context: context,
      builder: (_) => _EditPartnerProfileDialog(profile: profile),
    );
    if (res == null || !context.mounted) return;
    try {
      await context.read<PartnerRepository>().updateProfile(
            legalName: res.legalName,
            businessName: res.businessName,
            businessDescription: res.description,
            experienceYears: res.experienceYears,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, 'Business profile updated.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _addServiceAreaDialog(BuildContext context) async {
    final cities = context.read<VendorWorkspaceCubit>().state.cities;
    if (cities.isEmpty) return;
    final result = await showDialog<
        ({
          String cityId,
          String coverageType,
          String? areaId,
          double? radius,
        })>(
      context: context,
      builder: (_) => _AddServiceAreaDialog(
        cities: cities,
        locationsRepo: context.read<CoreServices>().locationsRepository,
      ),
    );
    if (result == null || !context.mounted) return;
    try {
      await context.read<PartnerRepository>().addServiceArea(
            cityId: result.cityId,
            areaId: result.areaId,
            coverageType: result.coverageType,
            serviceRadiusKm: result.radius,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, 'Service area saved.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _editVehicleDialog(
    BuildContext context,
    VehicleModel vehicle,
  ) async {
    final res = await showDialog<
        ({String make, String model, String rcNumber, int? year})>(
      context: context,
      builder: (_) => _EditVehicleDialog(vehicle: vehicle),
    );
    if (res == null || !context.mounted) return;
    try {
      await context.read<PartnerRepository>().updateVehicle(
            vehicle.id,
            make: res.make,
            model: res.model,
            rcNumber: res.rcNumber,
            manufacturingYear: res.year,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(
          context,
          'Vehicle ${vehicle.registrationNumber} updated.',
        );
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _registerVehicleDialog(BuildContext context) async {
    final types = context.read<PartnerHubCubit>().state.vehicleTypes;
    if (types.isEmpty) {
      AppFeedback.showInfo(context, 'No vehicle types available yet.');
      return;
    }
    final res = await showDialog<_VehicleFormResult>(
      context: context,
      builder: (_) => _RegisterVehicleDialog(types: types),
    );
    if (res == null || res.reg.isEmpty || !context.mounted) return;

    try {
      await context.read<PartnerRepository>().registerVehicle(
            vehicleTypeId: res.typeId,
            registrationNumber: res.reg,
            ownershipType: res.ownership,
            ownerName: res.ownership != 'OWNER' ? res.ownerName : null,
            make: res.make,
            model: res.model,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, 'Vehicle ${res.reg} registered.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  Future<void> _uploadVehicleDoc(
    BuildContext context,
    String vehicleId,
  ) async {
    final result = await showDialog<({String docType, String expiry})>(
      context: context,
      builder: (_) => const _UploadVehicleDocDialog(),
    );
    if (result == null || !context.mounted) return;

    final picked = await pickDocumentMultipart();
    if (picked == null || !context.mounted) return;

    try {
      await context.read<PartnerRepository>().uploadVehicleDocument(
            vehicleId: vehicleId,
            documentType: result.docType,
            expiryDate: result.expiry.isEmpty ? null : result.expiry,
            file: picked.file,
          );
      if (!context.mounted) return;
      await context.read<PartnerHubCubit>().loadAll();
      if (context.mounted) {
        AppFeedback.showSuccess(context, '${result.docType} uploaded.');
      }
    } catch (e) {
      if (context.mounted) AppFeedback.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<PartnerHubCubit>().state;
    final docs = state.documents;
    final skills = state.skills;
    final areas = state.serviceAreas;
    final vehicles = state.vehicles;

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
          if (state.profile != null) ...[
            AppCard(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.business_outlined, color: c.primary),
                title: Text(
                  state.profile!.businessName?.isNotEmpty == true
                      ? state.profile!.businessName!
                      : state.profile!.legalName,
                ),
                subtitle: Text(
                  '${state.profile!.legalName} • ${state.profile!.experienceYears} yrs experience',
                ),
                trailing: TextButton.icon(
                  onPressed: () => _editProfileDialog(context, state.profile!),
                  icon: const Icon(Icons.edit_outlined, size: 17),
                  label: const Text('Edit Profile'),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          SectionHeader(
            title: 'Partner KYC Documents',
            icon: Icons.verified_user_outlined,
            count: docs.length,
            actionLabel: 'Upload',
            onAction: () => _uploadPartnerDoc(context),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && docs.isEmpty)
            const LoadingShimmerList(itemCount: 2, itemHeight: 72)
          else if (docs.isEmpty)
            AppCard(
              child: EmptyStateView(
                icon: Icons.upload_file_outlined,
                title: 'No KYC Documents Yet',
                subtitle: 'Upload PAN, Aadhaar or GST certificate for approval.',
                actionLabel: 'Upload Document',
                onAction: () => _uploadPartnerDoc(context),
              ),
            )
          else
            Column(
              children: [
                for (int i = 0; i < docs.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: StaggeredEntrance(
                      index: i,
                      child: AppCard(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: StatusBadge.colorForStatus(
                                  context,
                                  docs[i].verificationStatus,
                                ).withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusMd),
                              ),
                              child: Icon(
                                Icons.description_outlined,
                                color: StatusBadge.colorForStatus(
                                  context,
                                  docs[i].verificationStatus,
                                ),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    docs[i].documentType,
                                    style:
                                        Theme.of(context).textTheme.titleSmall,
                                  ),
                                  Text(
                                    docs[i].rejectionReason ??
                                        'Uploaded ${AppFormatters.dateOnly(docs[i].uploadedAt)}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: docs[i].rejectionReason != null
                                              ? c.danger
                                              : c.textSecondary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            StatusBadge(
                              status: docs[i].verificationStatus,
                              compact: true,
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
            title: 'Skills & Categories',
            icon: Icons.handyman_outlined,
            iconColor: c.secondary,
            count: skills.length,
            actionLabel: 'Add Skill',
            onAction: () => _addSkillDialog(context),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && skills.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 60)
          else if (skills.isEmpty)
            const AppCard(
              child: Text('No service skills added yet. Tap Add Skill above.'),
            )
          else
            AppCard(
              child: Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: skills
                    .map(
                      (s) => Chip(
                        label: Text(
                          '${s.categoryName ?? s.serviceCategoryId} (${s.experienceYears}y)',
                        ),
                        avatar: Icon(
                          s.verificationStatus == 'VERIFIED'
                              ? Icons.verified
                              : Icons.hourglass_top,
                          size: 16,
                          color: s.verificationStatus == 'VERIFIED'
                              ? c.success
                              : c.warning,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Service Areas',
            icon: Icons.map_outlined,
            iconColor: c.accent,
            count: areas.length,
            actionLabel: 'Add City',
            onAction: () => _addServiceAreaDialog(context),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && areas.isEmpty)
            const LoadingShimmerList(itemCount: 1, itemHeight: 60)
          else if (areas.isEmpty)
            const AppCard(
              child: Text('No service coverage areas configured yet.'),
            )
          else
            Column(
              children: areas
                  .map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: c.primary.withValues(alpha: 0.1),
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusSm),
                              ),
                              child: Icon(
                                Icons.location_city_rounded,
                                color: c.primary,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                '${a.cityName ?? a.cityId} (${a.coverageType})',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ),
                            if (a.serviceRadiusKm != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: c.secondary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusXl,
                                  ),
                                ),
                                child: Text(
                                  '${a.serviceRadiusKm} km',
                                  style: TextStyle(
                                    color: c.secondary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Fleet Vehicles',
            icon: Icons.local_shipping_outlined,
            count: vehicles.length,
            actionLabel: 'Register',
            onAction: () => _registerVehicleDialog(context),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (state.loading && vehicles.isEmpty)
            const LoadingShimmerList(itemCount: 2, itemHeight: 110)
          else if (vehicles.isEmpty)
            AppCard(
              child: EmptyStateView(
                icon: Icons.local_shipping_outlined,
                title: 'No Fleet Vehicles Registered',
                subtitle: 'Register vehicles to receive shifting & rental orders.',
                actionLabel: 'Register Vehicle',
                onAction: () => _registerVehicleDialog(context),
              ),
            )
          else
            Column(
              children: [
                for (int i = 0; i < vehicles.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: StaggeredEntrance(
                      index: i,
                      child: Builder(
                        builder: (ctx) {
                          final v = vehicles[i];
                          return AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: c.primary.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(
                                          AppSpacing.radiusMd,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.local_shipping_rounded,
                                        color: c.primary,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            v.registrationNumber,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                          Text(
                                            '${v.vehicleType?.typeName ?? ''} • ${v.make ?? ''} ${v.model ?? ''}'
                                                .trim(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    StatusBadge(
                                      status: v.verificationStatus,
                                      compact: true,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Wrap(
                                  spacing: AppSpacing.xs,
                                  runSpacing: AppSpacing.xs,
                                  children: [
                                    if (!v.isPrimary)
                                      ActionChip(
                                        avatar: Icon(
                                          Icons.star_outline_rounded,
                                          size: 16,
                                          color: c.primary,
                                        ),
                                        label: const Text('Set Primary'),
                                        onPressed: () async {
                                          try {
                                            await context
                                                .read<PartnerRepository>()
                                                .setPrimaryVehicle(v.id);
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
                                      )
                                    else
                                      Chip(
                                        avatar: Icon(
                                          Icons.star_rounded,
                                          size: 16,
                                          color: c.success,
                                        ),
                                        label: const Text('Primary'),
                                      ),
                                    ActionChip(
                                      avatar: Icon(
                                        v.isActive
                                            ? Icons.pause_circle_outline
                                            : Icons.play_circle_outline,
                                        size: 16,
                                        color: v.isActive ? c.warning : c.success,
                                      ),
                                      label: Text(
                                        v.isActive ? 'Deactivate' : 'Activate',
                                      ),
                                      onPressed: () async {
                                        try {
                                          await context
                                              .read<PartnerRepository>()
                                              .setVehicleStatus(
                                                v.id,
                                                !v.isActive,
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
                                    ),
                                    ActionChip(
                                      avatar: Icon(
                                        Icons.edit_outlined,
                                        size: 16,
                                        color: c.primary,
                                      ),
                                      label: const Text('Edit Details'),
                                      onPressed: () => _editVehicleDialog(ctx, v),
                                    ),
                                    ActionChip(
                                      avatar: Icon(
                                        Icons.upload_file_outlined,
                                        size: 16,
                                        color: c.secondary,
                                      ),
                                      label: Text('Docs (${v.documents.length})'),
                                      onPressed: () =>
                                          _uploadVehicleDoc(context, v.id),
                                    ),
                                  ],
                                ),
                                if (v.documents.isNotEmpty) ...[
                                  const Divider(),
                                  ...v.documents.map(
                                    (doc) => ListTile(
                                      dense: true,
                                      contentPadding: EdgeInsets.zero,
                                      leading: Icon(
                                        Icons.insert_drive_file_outlined,
                                        size: 18,
                                        color: c.icon,
                                      ),
                                      title: Text(doc.documentType),
                                      subtitle: doc.expiryDate != null
                                          ? Text('Expires ${doc.expiryDate}')
                                          : null,
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          StatusBadge(
                                            status: doc.verificationStatus,
                                            compact: true,
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.visibility_outlined,
                                              size: 18,
                                            ),
                                            onPressed: () =>
                                                BinaryDocPreviewSheet.show(
                                              context,
                                              apiClient: context
                                                  .read<CoreServices>()
                                                  .apiClient,
                                              endpointPath: ApiPaths
                                                  .partnerVehicleDocumentFile(
                                                v.id,
                                                doc.id,
                                              ),
                                              title:
                                                  '${v.registrationNumber} • ${doc.documentType}',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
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
            ),
        ],
      ),
    );
  }
}

class _PartnerDocTypeDialog extends StatefulWidget {
  const _PartnerDocTypeDialog();

  @override
  State<_PartnerDocTypeDialog> createState() => _PartnerDocTypeDialogState();
}

class _PartnerDocTypeDialogState extends State<_PartnerDocTypeDialog> {
  final _ctrl = TextEditingController(text: 'PAN');

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Upload KYC Document'),
      content: AppTextField(
        controller: _ctrl,
        label: 'Document Type Code',
        hint: 'PAN, AADHAAR, GST_CERT...',
        textCapitalization: TextCapitalization.characters,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Select File',
          expand: false,
          height: 40,
          onPressed: () =>
              Navigator.of(context).pop(_ctrl.text.trim().toUpperCase()),
        ),
      ],
    );
  }
}

class _AddSkillDialog extends StatefulWidget {
  const _AddSkillDialog({required this.categories});

  final List<ServiceCategoryModel> categories;

  @override
  State<_AddSkillDialog> createState() => _AddSkillDialogState();
}

class _AddSkillDialogState extends State<_AddSkillDialog> {
  late String _selectedId;
  final _expCtrl = TextEditingController(text: '2');

  @override
  void initState() {
    super.initState();
    _selectedId = widget.categories.first.id;
  }

  @override
  void dispose() {
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Service Skill'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _selectedId,
            decoration: const InputDecoration(labelText: 'Service Category'),
            items: widget.categories
                .map(
                  (c) => DropdownMenuItem(
                    value: c.id,
                    child: Text(c.categoryName),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _selectedId = v ?? _selectedId),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: _expCtrl,
            label: 'Experience (Years)',
            keyboardType: TextInputType.number,
          ),
        ],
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
          onPressed: () => Navigator.of(context).pop(
            (
              categoryId: _selectedId,
              exp: int.tryParse(_expCtrl.text.trim()) ?? 0,
            ),
          ),
        ),
      ],
    );
  }
}

class _AddServiceAreaDialog extends StatefulWidget {
  const _AddServiceAreaDialog({
    required this.cities,
    required this.locationsRepo,
  });

  final List<CityModel> cities;
  final LocationsRepository locationsRepo;

  @override
  State<_AddServiceAreaDialog> createState() => _AddServiceAreaDialogState();
}

class _AddServiceAreaDialogState extends State<_AddServiceAreaDialog> {
  late String _selectedCity;
  String _coverageType = 'CITY';
  String? _selectedAreaId;
  List<AreaModel> _areas = const [];
  bool _loadingAreas = false;
  final _radiusCtrl = TextEditingController(text: '15');

  @override
  void initState() {
    super.initState();
    _selectedCity = widget.cities.first.id;
    _loadAreas(_selectedCity);
  }

  Future<void> _loadAreas(String cityId) async {
    setState(() {
      _loadingAreas = true;
      _areas = const [];
      _selectedAreaId = null;
    });
    try {
      final list = await widget.locationsRepo.getCityAreas(cityId);
      if (mounted) {
        setState(() {
          _areas = list;
          _selectedAreaId = list.isNotEmpty ? list.first.id : null;
          _loadingAreas = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingAreas = false);
    }
  }

  @override
  void dispose() {
    _radiusCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Service Area'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              key: ValueKey('sa-city-$_selectedCity'),
              initialValue: _selectedCity,
              decoration: const InputDecoration(labelText: 'City'),
              items: widget.cities
                  .map(
                    (c) => DropdownMenuItem(value: c.id, child: Text(c.cityName)),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null || v == _selectedCity) return;
                setState(() => _selectedCity = v);
                _loadAreas(v);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              key: ValueKey('sa-cov-$_coverageType'),
              initialValue: _coverageType,
              decoration: const InputDecoration(labelText: 'Coverage Type'),
              items: const [
                DropdownMenuItem(value: 'CITY', child: Text('Entire City')),
                DropdownMenuItem(value: 'AREA', child: Text('Specific Locality / Area')),
              ],
              onChanged: (v) =>
                  setState(() => _coverageType = v ?? _coverageType),
            ),
            if (_coverageType == 'AREA') ...[
              const SizedBox(height: AppSpacing.sm),
              if (_loadingAreas)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: LinearProgressIndicator(),
                )
              else if (_areas.isEmpty)
                const Text('No areas found for this city.')
              else
                DropdownButtonFormField<String>(
                  key: ValueKey('sa-area-${_selectedAreaId ?? ''}'),
                  initialValue: _areas.any((a) => a.id == _selectedAreaId)
                      ? _selectedAreaId
                      : null,
                  decoration: const InputDecoration(labelText: 'Locality / Area'),
                  items: _areas
                      .map((a) =>
                          DropdownMenuItem(value: a.id, child: Text(a.areaName)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedAreaId = v),
                ),
            ],
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _radiusCtrl,
              label: 'Coverage Radius (km)',
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
          label: 'Save Area',
          expand: false,
          height: 40,
          onPressed: () {
            if (_coverageType == 'AREA' && _selectedAreaId == null) {
              AppFeedback.showInfo(context, 'Select an area or choose Entire City.');
              return;
            }
            Navigator.of(context).pop(
              (
                cityId: _selectedCity,
                coverageType: _coverageType,
                areaId: _coverageType == 'AREA' ? _selectedAreaId : null,
                radius: double.tryParse(_radiusCtrl.text.trim()),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _EditPartnerProfileDialog extends StatefulWidget {
  const _EditPartnerProfileDialog({required this.profile});

  final PartnerProfileModel profile;

  @override
  State<_EditPartnerProfileDialog> createState() =>
      _EditPartnerProfileDialogState();
}

class _EditPartnerProfileDialogState extends State<_EditPartnerProfileDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _legalCtrl;
  late final TextEditingController _bizCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _expCtrl;

  @override
  void initState() {
    super.initState();
    _legalCtrl = TextEditingController(text: widget.profile.legalName);
    _bizCtrl = TextEditingController(text: widget.profile.businessName ?? '');
    _descCtrl =
        TextEditingController(text: widget.profile.businessDescription ?? '');
    _expCtrl = TextEditingController(
      text: widget.profile.experienceYears.toString(),
    );
  }

  @override
  void dispose() {
    _legalCtrl.dispose();
    _bizCtrl.dispose();
    _descCtrl.dispose();
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Partner Profile'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: _legalCtrl,
                label: 'Legal Name',
                validator: (v) =>
                    AppValidators.requiredText(v, label: 'Legal name', minLength: 2),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _bizCtrl,
                label: 'Business Name (Optional)',
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _expCtrl,
                label: 'Experience Years',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _descCtrl,
                label: 'Business Description',
                maxLines: 3,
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
            Navigator.of(context).pop((
              legalName: _legalCtrl.text.trim(),
              businessName: _bizCtrl.text.trim(),
              description: _descCtrl.text.trim(),
              experienceYears: int.tryParse(_expCtrl.text.trim()) ?? 0,
            ));
          },
        ),
      ],
    );
  }
}

class _EditVehicleDialog extends StatefulWidget {
  const _EditVehicleDialog({required this.vehicle});

  final VehicleModel vehicle;

  @override
  State<_EditVehicleDialog> createState() => _EditVehicleDialogState();
}

class _EditVehicleDialogState extends State<_EditVehicleDialog> {
  late final TextEditingController _makeCtrl;
  late final TextEditingController _modelCtrl;
  late final TextEditingController _yearCtrl;
  late final TextEditingController _rcCtrl;

  @override
  void initState() {
    super.initState();
    _makeCtrl = TextEditingController(text: widget.vehicle.make ?? '');
    _modelCtrl = TextEditingController(text: widget.vehicle.model ?? '');
    _yearCtrl = TextEditingController(
      text: widget.vehicle.manufacturingYear?.toString() ?? '',
    );
    _rcCtrl = TextEditingController(text: widget.vehicle.rcNumber ?? '');
  }

  @override
  void dispose() {
    _makeCtrl.dispose();
    _modelCtrl.dispose();
    _yearCtrl.dispose();
    _rcCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit ${widget.vehicle.registrationNumber}'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(controller: _makeCtrl, label: 'Make'),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _modelCtrl, label: 'Model'),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: _yearCtrl,
              label: 'Manufacturing Year',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _rcCtrl, label: 'RC Number'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        AppButton(
          label: 'Update',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop((
            make: _makeCtrl.text.trim(),
            model: _modelCtrl.text.trim(),
            rcNumber: _rcCtrl.text.trim(),
            year: int.tryParse(_yearCtrl.text.trim()),
          )),
        ),
      ],
    );
  }
}

class _VehicleFormResult {
  const _VehicleFormResult({
    required this.typeId,
    required this.ownership,
    required this.reg,
    required this.make,
    required this.model,
    required this.ownerName,
  });

  final String typeId;
  final String ownership;
  final String reg;
  final String make;
  final String model;
  final String ownerName;
}

class _RegisterVehicleDialog extends StatefulWidget {
  const _RegisterVehicleDialog({required this.types});

  final List<VehicleTypeModel> types;

  @override
  State<_RegisterVehicleDialog> createState() => _RegisterVehicleDialogState();
}

class _RegisterVehicleDialogState extends State<_RegisterVehicleDialog> {
  late String _selectedTypeId;
  String _ownership = 'OWNER';
  final _regCtrl = TextEditingController();
  final _makeCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _ownerCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedTypeId = widget.types.first.id;
  }

  @override
  void dispose() {
    _regCtrl.dispose();
    _makeCtrl.dispose();
    _modelCtrl.dispose();
    _ownerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Register Fleet Vehicle'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedTypeId,
              decoration: const InputDecoration(labelText: 'Vehicle Type'),
              items: widget.types
                  .map(
                    (t) => DropdownMenuItem(value: t.id, child: Text(t.typeName)),
                  )
                  .toList(),
              onChanged: (v) =>
                  setState(() => _selectedTypeId = v ?? _selectedTypeId),
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(
              controller: _regCtrl,
              label: 'Registration Number',
              hint: 'KA01AB1234',
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _makeCtrl, label: 'Make (Optional)'),
            const SizedBox(height: AppSpacing.xs),
            AppTextField(controller: _modelCtrl, label: 'Model (Optional)'),
            const SizedBox(height: AppSpacing.xs),
            DropdownButtonFormField<String>(
              initialValue: _ownership,
              decoration: const InputDecoration(labelText: 'Ownership'),
              items: const [
                DropdownMenuItem(value: 'OWNER', child: Text('Owner')),
                DropdownMenuItem(value: 'LEASED', child: Text('Leased')),
                DropdownMenuItem(
                  value: 'AUTHORIZED_REPRESENTATIVE',
                  child: Text('Authorized Representative'),
                ),
              ],
              onChanged: (v) => setState(() => _ownership = v ?? 'OWNER'),
            ),
            if (_ownership != 'OWNER') ...[
              const SizedBox(height: AppSpacing.xs),
              AppTextField(
                controller: _ownerCtrl,
                label: 'Registered Owner Name',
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
          label: 'Register',
          expand: false,
          height: 40,
          onPressed: () => Navigator.of(context).pop(
            _VehicleFormResult(
              typeId: _selectedTypeId,
              ownership: _ownership,
              reg: _regCtrl.text.trim(),
              make: _makeCtrl.text.trim(),
              model: _modelCtrl.text.trim(),
              ownerName: _ownerCtrl.text.trim(),
            ),
          ),
        ),
      ],
    );
  }
}

class _UploadVehicleDocDialog extends StatefulWidget {
  const _UploadVehicleDocDialog();

  @override
  State<_UploadVehicleDocDialog> createState() =>
      _UploadVehicleDocDialogState();
}

class _UploadVehicleDocDialogState extends State<_UploadVehicleDocDialog> {
  String _docType = 'RC';
  final _expCtrl = TextEditingController();

  @override
  void dispose() {
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Upload Vehicle Document'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _docType,
            decoration: const InputDecoration(labelText: 'Document Type'),
            items: const [
              DropdownMenuItem(value: 'RC', child: Text('RC Book')),
              DropdownMenuItem(value: 'INSURANCE', child: Text('Insurance')),
              DropdownMenuItem(
                value: 'FITNESS',
                child: Text('Fitness Certificate'),
              ),
              DropdownMenuItem(
                value: 'POLLUTION_PUC',
                child: Text('Pollution PUC'),
              ),
              DropdownMenuItem(
                value: 'COMMERCIAL_PERMIT',
                child: Text('Commercial Permit'),
              ),
              DropdownMenuItem(
                value: 'OWNER_AUTHORIZATION',
                child: Text('Owner Authorization'),
              ),
            ],
            onChanged: (v) => setState(() => _docType = v ?? 'RC'),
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
