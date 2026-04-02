import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../my_bookings/presentation/state/local_booking_store.dart';
import '../../../owner_operations/presentation/state/local_owner_operations_store.dart';
import '../data/earnings_mock_data.dart';
import '../state/local_earnings_runtime_bridge.dart';
import '../widgets/earnings_widgets.dart';

class EarningsPage extends StatefulWidget {
  const EarningsPage({super.key});

  @override
  State<EarningsPage> createState() => _EarningsPageState();
}

class _EarningsPageState extends State<EarningsPage> {
  String _selectedPeriod = earningsPeriods.first;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([bookingStore, ownerOperationsStore]),
      builder: (context, _) {
        final textTheme = Theme.of(context).textTheme;
        final data = LocalEarningsRuntimeBridge.buildPeriodData(
          periodLabel: _selectedPeriod,
          sharedBookings: bookingStore.bookings.toList(growable: false),
          managedTurfs: ownerOperationsStore.managedTurfs.toList(
            growable: false,
          ),
        );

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
                                    'Earnings',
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
                                    data.bookingCountLabel,
                                    style: textTheme.labelLarge?.copyWith(
                                      color: AppColors.textOnDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Track revenue, settlements, and payout momentum.',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Review how bookings are turning into earnings across every owner period view.',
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
                                    child: _HeroMetric(
                                      label: 'Total earnings',
                                      value: data.totalEarnings,
                                    ),
                                  ),
                                  const _HeroDivider(),
                                  Expanded(
                                    child: _HeroMetric(
                                      label: 'Pending payout',
                                      value: data.pendingPayout,
                                    ),
                                  ),
                                  const _HeroDivider(),
                                  Expanded(
                                    child: _HeroMetric(
                                      label: 'Completed payout',
                                      value: data.completedPayout,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: earningsPeriods
                                  .map(
                                    (period) => EarningsFilterChip(
                                      label: period,
                                      isSelected: period == _selectedPeriod,
                                      onTap: () {
                                        setState(() {
                                          _selectedPeriod = period;
                                        });
                                      },
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: AppSpacing.xl),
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
                              childAspectRatio: 1.1,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return EarningsMetricCard(
                            metric: data.metrics[index],
                          );
                        }, childCount: data.metrics.length),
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
                        child: const _SectionHeader(
                          title: 'Trend Preview',
                          subtitle:
                              'A local revenue pattern view for the selected period',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: EarningsTrendChart(points: data.trendPoints),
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
                        child: const _SectionHeader(
                          title: 'Payout Summary',
                          subtitle:
                              'Settlement timing and finance actions remain UI-only for now',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Container(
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
                                data.payoutSummaryTitle,
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                data.payoutSummaryBody,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textMutedOnDark,
                                  height: 1.6,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              Wrap(
                                spacing: AppSpacing.sm,
                                runSpacing: AppSpacing.sm,
                                children: [
                                  _FinanceActionButton(
                                    label: 'Withdraw',
                                    onTap: () => _showPlaceholder(
                                      'Withdraw flow will be added in a later phase.',
                                    ),
                                  ),
                                  _FinanceActionButton(
                                    label: 'Download Report',
                                    onTap: () => _showPlaceholder(
                                      'Report downloads will be added in a later phase.',
                                    ),
                                  ),
                                  _FinanceActionButton(
                                    label: 'View Statement',
                                    onTap: () => _showPlaceholder(
                                      'Statements will be added in a later phase.',
                                    ),
                                  ),
                                  _FinanceActionButton(
                                    label: 'Payout Settings',
                                    onTap: () => _showPlaceholder(
                                      'Payout settings will be added in a later phase.',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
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
                        child: const _SectionHeader(
                          title: 'Revenue Breakdown',
                          subtitle:
                              'How the selected period is split across venues or sports',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverList.separated(
                        itemCount: data.breakdownItems.length,
                        itemBuilder: (context, index) => EarningsBreakdownRow(
                          item: data.breakdownItems[index],
                        ),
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
                        child: const _SectionHeader(
                          title: 'Recent Transactions',
                          subtitle:
                              'Recent revenue movements and payout-related events',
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
                      sliver: SliverList.separated(
                        itemCount: data.transactions.length,
                        itemBuilder: (context, index) => EarningsTransactionRow(
                          item: data.transactions[index],
                        ),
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

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.headlineSmall?.copyWith(
            color: AppColors.textOnDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textMutedOnDark,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({required this.label, required this.value});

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

class _HeroDivider extends StatelessWidget {
  const _HeroDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 44,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      color: Colors.white.withValues(alpha: 0.1),
    );
  }
}

class _FinanceActionButton extends StatelessWidget {
  const _FinanceActionButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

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
