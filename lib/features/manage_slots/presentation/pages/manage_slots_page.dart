import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../my_turf/presentation/models/managed_turf_item.dart';
import '../../../owner_operations/presentation/state/local_owner_operations_store.dart';
import '../models/manage_slots_models.dart';
import '../widgets/manage_slots_widgets.dart';

class ManageSlotsPage extends StatefulWidget {
  const ManageSlotsPage({super.key, required this.args});

  final ManageSlotsPageArgs? args;

  @override
  State<ManageSlotsPage> createState() => _ManageSlotsPageState();
}

class _ManageSlotsPageState extends State<ManageSlotsPage> {
  final Set<String> _selectedSlotIds = <String>{};
  final Map<String, List<ManageSlotItem>> _draftSlotsByDate =
      <String, List<ManageSlotItem>>{};
  final Set<String> _dirtyDateIds = <String>{};
  late String _selectedDateId;

  @override
  void initState() {
    super.initState();
    _selectedDateId = ownerOperationsStore.todayDateId;
  }

  bool get _hasPendingChanges => _dirtyDateIds.isNotEmpty;

  List<ManageSlotItem> _visibleSlotsFor(String turfId) {
    final draftSlots = _draftSlotsByDate[_selectedDateId];
    if (draftSlots != null) {
      return draftSlots;
    }

    return ownerOperationsStore.slotsFor(
      turfId: turfId,
      dateId: _selectedDateId,
    );
  }

  int _statusCount(List<ManageSlotItem> slots, ManageSlotStatus status) =>
      slots.where((slot) => slot.status == status).length;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ownerOperationsStore,
      builder: (context, _) {
        final args = widget.args;
        if (args == null) {
          return _ManageSlotsUnavailable(
            onBack: () => context.go(RouteNames.myTurf),
          );
        }

        final turfArgs =
            ownerOperationsStore.manageSlotsArgsForId(args.turfId) ?? args;
        final turf = ownerOperationsStore.turfById(args.turfId);
        if (turf == null) {
          return _ManageSlotsUnavailable(
            onBack: () => context.go(RouteNames.myTurf),
          );
        }

        final textTheme = Theme.of(context).textTheme;
        final dateOptions = ownerOperationsStore.dateOptions;
        final visibleSlots = _visibleSlotsFor(args.turfId);
        final selectedDate = dateOptions.firstWhere(
          (option) => option.id == _selectedDateId,
          orElse: () => dateOptions.isEmpty
              ? const ManageSlotDateOption(
                  id: '',
                  label: 'No day selected',
                  shortLabel: '--',
                )
              : dateOptions.first,
        );

        return Scaffold(
          backgroundColor: AppColors.backgroundDark,
          body: Stack(
            children: [
              Positioned(
                top: -120,
                right: -70,
                child: AmbientOrb(diameter: 270, color: turfArgs.accentColor),
              ),
              const Positioned(
                top: 260,
                left: -110,
                child: AmbientOrb(diameter: 220, color: AppColors.accent),
              ),
              SafeArea(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.md,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () => context.pop(),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white.withValues(
                                      alpha: 0.06,
                                    ),
                                    foregroundColor: AppColors.textOnDark,
                                  ),
                                  icon: const Icon(Icons.arrow_back_rounded),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    'Manage Slots',
                                    style: textTheme.headlineSmall?.copyWith(
                                      color: AppColors.textOnDark,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.sm,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.06),
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.xl,
                                    ),
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.08,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    '${visibleSlots.length} slots',
                                    style: textTheme.labelLarge?.copyWith(
                                      color: AppColors.textOnDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Control slot availability for ${turfArgs.turfName}.',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Change the day view, apply quick slot actions, and save the result into the shared local owner runtime.',
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMutedOnDark,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            _TurfSummaryCard(args: turfArgs, turf: turf),
                            const SizedBox(height: AppSpacing.lg),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.xl + 6,
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    turfArgs.accentColor.withValues(
                                      alpha: 0.28,
                                    ),
                                    AppColors.surfaceDarkAlt,
                                    AppColors.accent.withValues(alpha: 0.14),
                                  ],
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _SummaryMetric(
                                      label: 'Available',
                                      value:
                                          '${_statusCount(visibleSlots, ManageSlotStatus.available)}',
                                    ),
                                  ),
                                  const _SummaryDivider(),
                                  Expanded(
                                    child: _SummaryMetric(
                                      label: 'Booked',
                                      value:
                                          '${_statusCount(visibleSlots, ManageSlotStatus.booked)}',
                                    ),
                                  ),
                                  const _SummaryDivider(),
                                  Expanded(
                                    child: _SummaryMetric(
                                      label: 'Blocked',
                                      value:
                                          '${_statusCount(visibleSlots, ManageSlotStatus.blocked)}',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            Text(
                              'Select a day',
                              style: textTheme.headlineSmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            SizedBox(
                              height: 96,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: dateOptions.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: AppSpacing.sm),
                                itemBuilder: (context, index) {
                                  final option = dateOptions[index];
                                  return ManageSlotDateChip(
                                    option: option,
                                    isSelected: option.id == _selectedDateId,
                                    onTap: () {
                                      setState(() {
                                        _selectedDateId = option.id;
                                        _selectedSlotIds.clear();
                                      });
                                    },
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              'Showing ${selectedDate.label} - ${_selectedSlotIds.length} selected - ${_dirtyDateIds.length} day views pending save',
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColors.textMutedOnDark,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(
                                  AppRadius.xl + 2,
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _hasPendingChanges
                                        ? 'Local edits are ready to save into the shared runtime.'
                                        : 'Choose a slot, apply one quick action, then save when you are ready.',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: AppColors.textMutedOnDark,
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.md),
                                  Wrap(
                                    spacing: AppSpacing.sm,
                                    runSpacing: AppSpacing.sm,
                                    children: [
                                      _QuickActionButton(
                                        label: 'Block Slot',
                                        onTap: _selectedSlotIds.isEmpty
                                            ? null
                                            : () => _applyAction(
                                                turfId: args.turfId,
                                                status:
                                                    ManageSlotStatus.blocked,
                                              ),
                                      ),
                                      _QuickActionButton(
                                        label: 'Mark Available',
                                        onTap: _selectedSlotIds.isEmpty
                                            ? null
                                            : () => _applyAction(
                                                turfId: args.turfId,
                                                status:
                                                    ManageSlotStatus.available,
                                              ),
                                      ),
                                      _QuickActionButton(
                                        label: 'Mark Peak',
                                        onTap: _selectedSlotIds.isEmpty
                                            ? null
                                            : () => _applyAction(
                                                turfId: args.turfId,
                                                status: ManageSlotStatus.peak,
                                              ),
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
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: AppSpacing.md,
                              crossAxisSpacing: AppSpacing.md,
                              childAspectRatio: 1.08,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final slot = visibleSlots[index];
                          final isSelected = _selectedSlotIds.contains(slot.id);
                          return ManageSlotTile(
                            slot: slot,
                            isSelected: isSelected,
                            onTap: () {
                              if (slot.status == ManageSlotStatus.booked) {
                                _showMessage(
                                  'Booked slots stay locked in this local preview.',
                                );
                                return;
                              }

                              setState(() {
                                if (isSelected) {
                                  _selectedSlotIds.remove(slot.id);
                                } else {
                                  _selectedSlotIds.add(slot.id);
                                }
                              });
                            },
                          );
                        }, childCount: visibleSlots.length),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.xl,
                          AppSpacing.lg,
                          AppSpacing.md,
                        ),
                        child: Text(
                          'Status Legend',
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.textOnDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      sliver: SliverToBoxAdapter(child: StatusLegend()),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => _saveChanges(
                              turfId: args.turfId,
                              turfName: turfArgs.turfName,
                            ),
                            icon: const Icon(Icons.save_outlined),
                            label: const Text('Save Changes'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _applyAction({
    required String turfId,
    required ManageSlotStatus status,
  }) {
    if (_selectedSlotIds.isEmpty) {
      _showMessage('Select at least one editable slot first.');
      return;
    }

    final currentSlots = _visibleSlotsFor(turfId);
    var updatedCount = 0;
    final nextSlots = currentSlots
        .map((slot) {
          if (!_selectedSlotIds.contains(slot.id) ||
              slot.status == ManageSlotStatus.booked) {
            return slot;
          }

          updatedCount += 1;
          return slot.copyWith(status: status, note: _noteForStatus(status));
        })
        .toList(growable: false);

    if (updatedCount == 0) {
      _showMessage('Booked slots cannot be changed from this screen.');
      return;
    }

    setState(() {
      _draftSlotsByDate[_selectedDateId] = nextSlots;
      _dirtyDateIds.add(_selectedDateId);
      _selectedSlotIds.clear();
    });

    _showMessage('${_statusActionLabel(status)} ready to save locally.');
  }

  void _saveChanges({required String turfId, required String turfName}) {
    if (!_hasPendingChanges) {
      _showMessage('No local slot changes to save yet.');
      return;
    }

    final pendingDraft = <String, List<ManageSlotItem>>{
      for (final dateId in _dirtyDateIds)
        dateId: List<ManageSlotItem>.of(_draftSlotsByDate[dateId] ?? const []),
    };

    final didSave = ownerOperationsStore.saveSlotsForDates(
      turfId: turfId,
      slotsByDate: pendingDraft,
    );

    if (!didSave) {
      _showMessage('Local save could not be applied for $turfName.');
      return;
    }

    setState(() {
      for (final dateId in _dirtyDateIds) {
        _draftSlotsByDate.remove(dateId);
      }
      _dirtyDateIds.clear();
      _selectedSlotIds.clear();
    });

    _showMessage('Saved local slot changes for $turfName.');
  }

  String _noteForStatus(ManageSlotStatus status) {
    switch (status) {
      case ManageSlotStatus.available:
        return 'Marked available in local owner runtime';
      case ManageSlotStatus.booked:
        return 'Booked slots stay locked';
      case ManageSlotStatus.blocked:
        return 'Blocked locally by owner action';
      case ManageSlotStatus.peak:
        return 'Marked as peak demand in local runtime';
    }
  }

  String _statusActionLabel(ManageSlotStatus status) {
    switch (status) {
      case ManageSlotStatus.available:
        return 'Availability update';
      case ManageSlotStatus.booked:
        return 'Booked slot update';
      case ManageSlotStatus.blocked:
        return 'Block update';
      case ManageSlotStatus.peak:
        return 'Peak update';
    }
  }

  void _showMessage(String message) {
    showAppMessage(context, message);
  }
}

class _TurfSummaryCard extends StatelessWidget {
  const _TurfSummaryCard({required this.args, required this.turf});

  final ManageSlotsPageArgs args;
  final ManagedTurfItem turf;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final statusConfig = _statusPresentation(turf.status);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl + 4),
            ),
            child: SizedBox(
              height: 166,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    args.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            args.accentColor.withValues(alpha: 0.45),
                            AppColors.surfaceDarkAlt,
                          ],
                        ),
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.05),
                          Colors.black.withValues(alpha: 0.68),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    left: AppSpacing.md,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                      ),
                      child: Text(
                        args.category,
                        style: textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    right: AppSpacing.md,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: statusConfig.background,
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        border: Border.all(color: statusConfig.border),
                      ),
                      child: Text(
                        statusConfig.label,
                        style: textTheme.labelLarge?.copyWith(
                          color: statusConfig.foreground,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.md,
                    right: AppSpacing.md,
                    bottom: AppSpacing.md,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          args.turfName,
                          style: textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          args.location,
                          style: textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.84),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                Expanded(
                  child: _SummaryMetric(
                    label: 'Base price',
                    value: 'Rs ${args.basePricePerHour.toStringAsFixed(0)}/hr',
                  ),
                ),
                const _SummaryDivider(),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Booked today',
                    value: '${turf.todayBookingsCount}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textMutedOnDark,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: textTheme.titleLarge?.copyWith(
            color: AppColors.textOnDark,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _SummaryDivider extends StatelessWidget {
  const _SummaryDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      color: Colors.white.withValues(alpha: 0.1),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textOnDark,
        side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
      ),
      child: Text(label),
    );
  }
}

class _ManageSlotsUnavailable extends StatelessWidget {
  const _ManageSlotsUnavailable({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: onBack,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.06),
                  foregroundColor: AppColors.textOnDark,
                ),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const Spacer(),
              Text(
                'Manage Slots unavailable',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'This screen needs turf context from My Turf before it can show slot controls.',
                style: textTheme.bodyLarge?.copyWith(
                  color: AppColors.textMutedOnDark,
                  height: 1.6,
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

_StatusPresentation _statusPresentation(ManagedTurfStatus status) {
  switch (status) {
    case ManagedTurfStatus.active:
      return _StatusPresentation(
        label: 'Active',
        foreground: AppColors.textOnDark,
        background: AppColors.primary.withValues(alpha: 0.16),
        border: AppColors.primary.withValues(alpha: 0.42),
      );
    case ManagedTurfStatus.maintenance:
      return _StatusPresentation(
        label: 'Maintenance',
        foreground: AppColors.textOnDark,
        background: AppColors.accent.withValues(alpha: 0.14),
        border: AppColors.accent.withValues(alpha: 0.34),
      );
    case ManagedTurfStatus.inactive:
      return _StatusPresentation(
        label: 'Inactive',
        foreground: AppColors.textMutedOnDark,
        background: Colors.white.withValues(alpha: 0.06),
        border: Colors.white.withValues(alpha: 0.12),
      );
  }
}

class _StatusPresentation {
  const _StatusPresentation({
    required this.label,
    required this.foreground,
    required this.background,
    required this.border,
  });

  final String label;
  final Color foreground;
  final Color background;
  final Color border;
}
