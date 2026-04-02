import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/session/local_session_store.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../owner_operations/presentation/state/local_owner_operations_store.dart';
import '../data/owner_dashboard_mock_data.dart';
import '../widgets/owner_dashboard_widgets.dart';

class OwnerDashboardPage extends StatelessWidget {
  const OwnerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ownerOperationsStore,
      builder: (context, _) {
        final textTheme = Theme.of(context).textTheme;
        final dashboardStats = ownerOperationsStore.dashboardStats;
        final availabilitySnapshot = ownerOperationsStore.availabilitySnapshot;
        final primaryManagedTurf =
            ownerOperationsStore.primaryManagedTurfPreview;
        final heroHeadline =
            '${ownerOperationsStore.totalTodayAvailableSlots} open slots live';
        final heroDetail =
            '${ownerOperationsStore.totalTodayBlockedSlots} blocked locally - ${availabilitySnapshot.peakWindowLabel}';
        final portfolioLines = <String>[
          '${ownerOperationsStore.managedTurfCount} venues connected in local runtime',
          '${ownerOperationsStore.activeTurfCount} active, ${ownerOperationsStore.maintenanceTurfCount} maintenance, ${ownerOperationsStore.inactiveTurfCount} inactive',
          '${ownerOperationsStore.totalTodayBookedSlots} booked windows currently locked',
        ];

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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.md,
                                          vertical: AppSpacing.sm,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(
                                            alpha: 0.06,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.xl,
                                          ),
                                          border: Border.all(
                                            color: Colors.white.withValues(
                                              alpha: 0.08,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.storefront_rounded,
                                              size: 18,
                                              color: AppColors.primary,
                                            ),
                                            const SizedBox(
                                              width: AppSpacing.xs,
                                            ),
                                            Text(
                                              primaryManagedTurf?.name ??
                                                  'Owner operations runtime',
                                              style: textTheme.labelLarge
                                                  ?.copyWith(
                                                    color: AppColors.textOnDark,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: AppSpacing.md),
                                      Text(
                                        'Good evening, Arjun.',
                                        style: textTheme.displaySmall?.copyWith(
                                          color: AppColors.textOnDark,
                                          fontSize: 30,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: -0.6,
                                        ),
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        'Here is how your local owner runtime is performing today in Bangalore.',
                                        style: textTheme.bodyLarge?.copyWith(
                                          color: AppColors.textMutedOnDark,
                                          height: 1.6,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Column(
                                  children: [
                                    Container(
                                      width: 52,
                                      height: 52,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(
                                          alpha: 0.08,
                                        ),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white.withValues(
                                            alpha: 0.08,
                                          ),
                                        ),
                                      ),
                                      child: IconButton(
                                        onPressed: () => _showPlaceholder(
                                          context,
                                          'Owner notifications will be added in a later phase.',
                                        ),
                                        icon: const Icon(
                                          Icons.notifications_none_rounded,
                                          color: AppColors.textOnDark,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.sm),
                                    TextButton(
                                      onPressed: () =>
                                          context.go(RouteNames.ownerProfile),
                                      style: TextButton.styleFrom(
                                        foregroundColor: AppColors.textOnDark,
                                        padding: EdgeInsets.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: const Text('Profile'),
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    TextButton(
                                      onPressed: () {
                                        sessionStore.setActiveRole(
                                          UserRole.user,
                                        );
                                        context.go(RouteNames.userHome);
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: AppColors.primary,
                                        padding: EdgeInsets.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: const Text('Switch role'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.xl + 6,
                                ),
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF143523),
                                    Color(0xFF1F8A4C),
                                    Color(0xFF0F1C17),
                                  ],
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.sm,
                                          vertical: AppSpacing.xs,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(
                                            alpha: 0.16,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.xl,
                                          ),
                                        ),
                                        child: Text(
                                          'Today at a glance',
                                          style: textTheme.labelLarge?.copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        availabilitySnapshot.utilizationLabel,
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: Colors.white.withValues(
                                            alpha: 0.82,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: AppSpacing.md),
                                  Text(
                                    heroHeadline,
                                    style: textTheme.displaySmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 28,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text(
                                    heroDetail,
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: 0.84,
                                      ),
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            const DashboardSectionHeader(
                              title: 'Performance',
                              subtitle:
                                  'High-signal metrics for live owner operations and availability',
                            ),
                            const SizedBox(height: AppSpacing.md),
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
                              childAspectRatio: 1.16,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return OwnerStatCard(stat: dashboardStats[index]);
                        }, childCount: dashboardStats.length),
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
                        child: const DashboardSectionHeader(
                          title: 'Quick Actions',
                          subtitle:
                              'Common owner tasks kept ready for the next operational phases',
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
                              crossAxisCount: 3,
                              mainAxisSpacing: AppSpacing.md,
                              crossAxisSpacing: AppSpacing.md,
                              childAspectRatio: 0.84,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final action = ownerQuickActions[index];
                          return OwnerQuickActionTile(
                            action: action,
                            onTap: () =>
                                _handleQuickActionTap(context, action.title),
                          );
                        }, childCount: ownerQuickActions.length),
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
                        child: const DashboardSectionHeader(
                          title: 'Today\'s Bookings',
                          subtitle:
                              'A quick look at confirmed and pending sessions for the venue',
                          actionLabel: 'Local mock',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverList.separated(
                        itemCount: ownerTodayBookings.length,
                        itemBuilder: (context, index) {
                          return OwnerBookingTile(
                            booking: ownerTodayBookings[index],
                          );
                        },
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.md),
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
                        child: const DashboardSectionHeader(
                          title: 'Operations Snapshot',
                          subtitle:
                              'Availability and operational cues to help plan the rest of the day',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          children: [
                            SnapshotCard(
                              title: 'Today\'s Availability',
                              icon: Icons.schedule_rounded,
                              accentColor: AppColors.primary,
                              lines: [
                                availabilitySnapshot.openSlotsLabel,
                                availabilitySnapshot.peakWindowLabel,
                                availabilitySnapshot.utilizationLabel,
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                            SnapshotCard(
                              title: 'Portfolio Summary',
                              icon: Icons.storefront_rounded,
                              accentColor: AppColors.accent,
                              lines: portfolioLines,
                            ),
                          ],
                        ),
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
                        child: const DashboardSectionHeader(
                          title: 'Managed Turf',
                          subtitle:
                              'Your live venue preview, ready for deeper management in later phases',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        0,
                        AppSpacing.lg,
                        AppSpacing.xl,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _ManagedTurfCard(
                          surfaceLabel:
                              primaryManagedTurf?.surfaceLabel ??
                              'No turf selected',
                          name: primaryManagedTurf?.name ?? 'No turf connected',
                          location:
                              primaryManagedTurf?.location ??
                              'Shared local owner runtime',
                          openHours:
                              primaryManagedTurf?.openHours ??
                              'Seed mock data has not been connected yet.',
                          imageUrl: primaryManagedTurf?.imageUrl ?? '',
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

  void _showPlaceholder(BuildContext context, String message) {
    showPlaceholderMessage(context, message);
  }

  void _handleQuickActionTap(BuildContext context, String title) {
    switch (title) {
      case 'Manage Slots':
        if (ownerOperationsStore.managedTurfs.isEmpty) {
          _showPlaceholder(context, 'No managed turf is available yet.');
          return;
        }

        final args = ownerOperationsStore.manageSlotsArgsForId(
          ownerOperationsStore.managedTurfs.first.id,
        );
        if (args == null) {
          _showPlaceholder(context, 'Manage Slots is unavailable right now.');
          return;
        }

        context.push(RouteNames.manageSlots, extra: args);
        return;
      case 'View Bookings':
        context.go(RouteNames.ownerBookings);
        return;
      case 'Earnings':
        context.go(RouteNames.earnings);
        return;
      default:
        _showPlaceholder(context, '$title will open in a later owner phase.');
    }
  }
}

class _ManagedTurfCard extends StatelessWidget {
  const _ManagedTurfCard({
    required this.surfaceLabel,
    required this.name,
    required this.location,
    required this.openHours,
    required this.imageUrl,
  });

  final String surfaceLabel;
  final String name;
  final String location;
  final String openHours;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
              height: 190,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.45),
                            AppColors.surfaceDarkAlt,
                          ],
                        ),
                      ),
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.06),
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
                        surfaceLabel,
                        style: textTheme.labelLarge?.copyWith(
                          color: Colors.white,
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
                          name,
                          style: textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          location,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.schedule_rounded,
                      color: AppColors.primary,
                      size: 18,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        openHours,
                        style: textTheme.bodyLarge?.copyWith(
                          color: AppColors.textOnDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                OutlinedButton.icon(
                  onPressed: () => context.go(RouteNames.myTurf),
                  icon: const Icon(Icons.tune_rounded),
                  label: const Text('Venue Controls'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textOnDark,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.md,
                    ),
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
