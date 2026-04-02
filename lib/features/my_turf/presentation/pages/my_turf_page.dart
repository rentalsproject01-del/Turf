import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../owner_operations/presentation/state/local_owner_operations_store.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../data/my_turf_mock_data.dart';
import '../models/managed_turf_item.dart';
import '../widgets/my_turf_card.dart';
import '../widgets/my_turf_empty_state.dart';

class MyTurfPage extends StatefulWidget {
  const MyTurfPage({super.key});

  @override
  State<MyTurfPage> createState() => _MyTurfPageState();
}

class _MyTurfPageState extends State<MyTurfPage> {
  String _selectedFilter = managedTurfFilters.first;

  List<ManagedTurfItem> _visibleTurfs(List<ManagedTurfItem> turfs) {
    switch (_selectedFilter) {
      case 'Active':
        return turfs
            .where((item) => item.status == ManagedTurfStatus.active)
            .toList();
      case 'Maintenance':
        return turfs
            .where((item) => item.status == ManagedTurfStatus.maintenance)
            .toList();
      case 'Inactive':
        return turfs
            .where((item) => item.status == ManagedTurfStatus.inactive)
            .toList();
      case 'All':
        return turfs;
      default:
        return turfs;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ownerOperationsStore,
      builder: (context, _) {
        final textTheme = Theme.of(context).textTheme;
        final managedTurfs = ownerOperationsStore.managedTurfs;
        final visibleTurfs = _visibleTurfs(managedTurfs);
        final activeCount = ownerOperationsStore.activeTurfCount;
        final totalTodayBookings = ownerOperationsStore.totalTodayBookedSlots;
        final openSlotsToday = ownerOperationsStore.totalTodayAvailableSlots;

        return Scaffold(
          backgroundColor: AppColors.backgroundDark,
          body: Stack(
            children: [
              const Positioned(
                top: -120,
                right: -70,
                child: AmbientOrb(diameter: 270, color: AppColors.primary),
              ),
              const Positioned(
                top: 250,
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
                                  onPressed: () =>
                                      context.go(RouteNames.ownerDashboard),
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
                                    'My Turf',
                                    style: textTheme.headlineSmall?.copyWith(
                                      color: AppColors.textOnDark,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                _TopCountChip(
                                  label: '${managedTurfs.length} venues',
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Manage your venues with full operational visibility.',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Track status, bookings, and readiness across every turf you manage.',
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMutedOnDark,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            _SummaryBanner(
                              activeCount: activeCount,
                              totalTodayBookings: totalTodayBookings,
                              openSlotsToday: openSlotsToday,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: managedTurfFilters
                                  .map(
                                    (filter) => _FilterChip(
                                      label: filter,
                                      isSelected: filter == _selectedFilter,
                                      onTap: () {
                                        setState(() {
                                          _selectedFilter = filter;
                                        });
                                      },
                                    ),
                                  )
                                  .toList(),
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
                              child: Row(
                                children: [
                                  Container(
                                    width: 46,
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.14,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.lg,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add_business_rounded,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Add another venue',
                                          style: textTheme.titleLarge?.copyWith(
                                            color: AppColors.textOnDark,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        Text(
                                          'New turf creation will be connected in a later phase.',
                                          style: textTheme.bodyMedium?.copyWith(
                                            color: AppColors.textMutedOnDark,
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  ElevatedButton(
                                    onPressed: () => _showPlaceholder(
                                      'Add new turf flow will be added in a later phase.',
                                    ),
                                    child: const Text('Add'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (visibleTurfs.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            AppSpacing.md,
                            AppSpacing.lg,
                            AppSpacing.xl,
                          ),
                          child: MyTurfEmptyState(
                            onAddTap: () => _showPlaceholder(
                              'Add new turf flow will be added in a later phase.',
                            ),
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          0,
                          AppSpacing.lg,
                          AppSpacing.xl,
                        ),
                        sliver: SliverList.separated(
                          itemCount: visibleTurfs.length,
                          itemBuilder: (context, index) {
                            final turf = visibleTurfs[index];
                            return MyTurfCard(
                              turf: turf,
                              onTap: () => _showPlaceholder(
                                '${turf.name} management details will be added in a later phase.',
                              ),
                              onEditTap: () => _showPlaceholder(
                                'Edit turf is a placeholder for this phase.',
                              ),
                              onManageTap: () {
                                final args = ownerOperationsStore
                                    .manageSlotsArgsForId(turf.id);
                                if (args == null) {
                                  _showPlaceholder(
                                    'Slot controls are unavailable for this turf right now.',
                                  );
                                  return;
                                }

                                context.push(
                                  RouteNames.manageSlots,
                                  extra: args,
                                );
                              },
                            );
                          },
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.md),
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

  void _showPlaceholder(String message) {
    showPlaceholderMessage(context, message);
  }
}

class _TopCountChip extends StatelessWidget {
  const _TopCountChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Text(
        label,
        style: textTheme.labelLarge?.copyWith(color: AppColors.textOnDark),
      ),
    );
  }
}

class _SummaryBanner extends StatelessWidget {
  const _SummaryBanner({
    required this.activeCount,
    required this.totalTodayBookings,
    required this.openSlotsToday,
  });

  final int activeCount;
  final int totalTodayBookings;
  final int openSlotsToday;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl + 6),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.28),
            AppColors.surfaceDarkAlt,
            AppColors.accent.withValues(alpha: 0.14),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _MetricColumn(label: 'Active venues', value: '$activeCount'),
          ),
          const _DividerLine(),
          Expanded(
            child: _MetricColumn(
              label: 'Today\'s bookings',
              value: '$totalTodayBookings',
            ),
          ),
          const _DividerLine(),
          Expanded(
            child: _MetricColumn(
              label: 'Open slots today',
              value: '$openSlotsToday',
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({required this.label, required this.value});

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

class _DividerLine extends StatelessWidget {
  const _DividerLine();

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

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Text(
            label,
            style: textTheme.labelLarge?.copyWith(
              color: isSelected ? Colors.white : AppColors.textOnDark,
            ),
          ),
        ),
      ),
    );
  }
}
