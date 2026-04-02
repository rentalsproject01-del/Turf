import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../my_bookings/presentation/state/local_booking_store.dart';
import '../../../owner_operations/presentation/state/local_owner_operations_store.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../data/owner_bookings_mock_data.dart';
import '../models/owner_booking_item.dart';
import '../state/local_owner_bookings_bridge.dart';
import '../widgets/owner_bookings_widgets.dart';

class OwnerBookingsPage extends StatefulWidget {
  const OwnerBookingsPage({super.key});

  @override
  State<OwnerBookingsPage> createState() => _OwnerBookingsPageState();
}

class _OwnerBookingsPageState extends State<OwnerBookingsPage> {
  String _selectedFilter = ownerBookingFilters.first;

  List<OwnerBookingItem> _visibleBookings(List<OwnerBookingItem> bookings) {
    switch (_selectedFilter) {
      case 'Upcoming':
        return bookings
            .where((booking) => booking.status == OwnerBookingStatus.upcoming)
            .toList();
      case 'Ongoing':
        return bookings
            .where((booking) => booking.status == OwnerBookingStatus.ongoing)
            .toList();
      case 'Completed':
        return bookings
            .where((booking) => booking.status == OwnerBookingStatus.completed)
            .toList();
      case 'Cancelled':
        return bookings
            .where((booking) => booking.status == OwnerBookingStatus.cancelled)
            .toList();
      case 'All':
        return bookings;
      default:
        return bookings;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([bookingStore, ownerOperationsStore]),
      builder: (context, _) {
        final textTheme = Theme.of(context).textTheme;
        final allBookings = LocalOwnerBookingsBridge.buildVisibleBookings(
          sharedBookings: bookingStore.bookings.toList(growable: false),
          managedTurfs: ownerOperationsStore.managedTurfs.toList(
            growable: false,
          ),
        );
        final visibleBookings = _visibleBookings(allBookings);

        return Scaffold(
          backgroundColor: AppColors.backgroundDark,
          body: Stack(
            children: [
              const Positioned(
                top: -120,
                right: -70,
                child: AmbientOrb(diameter: 260, color: AppColors.primary),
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
                                    'Owner Bookings',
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
                                    '${allBookings.length} total',
                                    style: textTheme.labelLarge?.copyWith(
                                      color: AppColors.textOnDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Review reservations across all your managed venues.',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Track player bookings, payment state, and operational status in one owner-friendly queue.',
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMutedOnDark,
                                height: 1.6,
                              ),
                            ),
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
                                    AppColors.primary.withValues(alpha: 0.28),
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
                                      label: 'Upcoming',
                                      value:
                                          '${LocalOwnerBookingsBridge.countForStatus(allBookings, OwnerBookingStatus.upcoming)}',
                                    ),
                                  ),
                                  const _SummaryDivider(),
                                  Expanded(
                                    child: _SummaryMetric(
                                      label: 'Ongoing',
                                      value:
                                          '${LocalOwnerBookingsBridge.countForStatus(allBookings, OwnerBookingStatus.ongoing)}',
                                    ),
                                  ),
                                  const _SummaryDivider(),
                                  Expanded(
                                    child: _SummaryMetric(
                                      label: 'Completed',
                                      value:
                                          '${LocalOwnerBookingsBridge.countForStatus(allBookings, OwnerBookingStatus.completed)}',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: ownerBookingFilters
                                  .map(
                                    (filter) => OwnerBookingFilterChip(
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
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              visibleBookings.isEmpty
                                  ? 'No bookings match this filter right now.'
                                  : '${visibleBookings.length} bookings in $_selectedFilter view.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColors.textMutedOnDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (visibleBookings.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            AppSpacing.md,
                            AppSpacing.lg,
                            AppSpacing.xl,
                          ),
                          child: OwnerBookingsEmptyState(
                            filterLabel: _selectedFilter.toLowerCase(),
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
                          itemCount: visibleBookings.length,
                          itemBuilder: (context, index) {
                            final booking = visibleBookings[index];
                            return OwnerBookingCard(
                              booking: booking,
                              onTap: () => _showPlaceholder(
                                'Detailed owner booking view will be added in a later phase.',
                              ),
                              onPrimaryActionTap: () => _showPlaceholder(
                                '${_primaryActionLabelForStatus(booking.status)} is a placeholder for this phase.',
                              ),
                              onSecondaryActionTap: () => _showPlaceholder(
                                'Contact player action will be added in a later phase.',
                              ),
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

  String _primaryActionLabelForStatus(OwnerBookingStatus status) {
    switch (status) {
      case OwnerBookingStatus.upcoming:
        return 'Approve';
      case OwnerBookingStatus.ongoing:
        return 'Mark complete';
      case OwnerBookingStatus.completed:
        return 'View note';
      case OwnerBookingStatus.cancelled:
        return 'Review booking';
    }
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
