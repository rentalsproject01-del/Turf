import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../models/earnings_models.dart';

const earningsPeriods = <String>[
  'Today',
  'This Week',
  'This Month',
  'This Year',
];

const earningsDataByPeriod = <String, EarningsPeriodData>{
  'Today': EarningsPeriodData(
    totalEarnings: 'Rs 9,600',
    pendingPayout: 'Rs 1,800',
    completedPayout: 'Rs 7,800',
    averageBookingValue: 'Rs 1,200',
    bookingCountLabel: '8 bookings today',
    payoutSummaryTitle: 'Next payout expected by 8:00 PM',
    payoutSummaryBody:
        'Two completed sessions are still pending settlement in this UI preview.',
    metrics: [
      EarningsSummaryMetric(
        label: 'Today',
        value: 'Rs 9.6k',
        icon: Icons.today_rounded,
        accentColor: AppColors.primary,
      ),
      EarningsSummaryMetric(
        label: 'Pending',
        value: 'Rs 1.8k',
        icon: Icons.hourglass_bottom_rounded,
        accentColor: AppColors.accent,
      ),
      EarningsSummaryMetric(
        label: 'Settled',
        value: 'Rs 7.8k',
        icon: Icons.account_balance_wallet_rounded,
        accentColor: Color(0xFF38BDF8),
      ),
      EarningsSummaryMetric(
        label: 'Avg booking',
        value: 'Rs 1.2k',
        icon: Icons.receipt_long_rounded,
        accentColor: Color(0xFFFB7185),
      ),
    ],
    trendPoints: [
      EarningsTrendPoint(label: '6A', amount: 1200),
      EarningsTrendPoint(label: '9A', amount: 800),
      EarningsTrendPoint(label: '12P', amount: 1000),
      EarningsTrendPoint(label: '3P', amount: 900),
      EarningsTrendPoint(label: '6P', amount: 2200, isHighlighted: true),
      EarningsTrendPoint(label: '9P', amount: 1800),
    ],
    breakdownItems: [
      EarningsBreakdownItem(
        label: 'Football',
        amountLabel: 'Rs 5,400',
        shareLabel: '56%',
        accentColor: AppColors.primary,
      ),
      EarningsBreakdownItem(
        label: 'Box Cricket',
        amountLabel: 'Rs 2,700',
        shareLabel: '28%',
        accentColor: AppColors.accent,
      ),
      EarningsBreakdownItem(
        label: 'Badminton',
        amountLabel: 'Rs 1,500',
        shareLabel: '16%',
        accentColor: Color(0xFF38BDF8),
      ),
    ],
    transactions: [
      EarningsTransactionItem(
        title: 'Apr 3, 2026 · Green Valley Sports Arena',
        subtitle: '8 completed bookings · UPI and card mix',
        amountLabel: 'Rs 9,600',
        statusLabel: 'Partially settled',
        accentColor: AppColors.primary,
      ),
      EarningsTransactionItem(
        title: 'Apr 3, 2026 · Priya Kumar session',
        subtitle: 'Box Cricket · 5:00 PM - 6:00 PM',
        amountLabel: 'Rs 1,500',
        statusLabel: 'Settled',
        accentColor: AppColors.accent,
      ),
    ],
  ),
  'This Week': EarningsPeriodData(
    totalEarnings: 'Rs 84,500',
    pendingPayout: 'Rs 9,200',
    completedPayout: 'Rs 75,300',
    averageBookingValue: 'Rs 1,330',
    bookingCountLabel: '63 bookings this week',
    payoutSummaryTitle: 'Weekly settlement closes on Sunday night',
    payoutSummaryBody:
        'Weekend traffic is driving the strongest payout momentum for this period.',
    metrics: [
      EarningsSummaryMetric(
        label: 'This week',
        value: 'Rs 84.5k',
        icon: Icons.calendar_view_week_rounded,
        accentColor: AppColors.primary,
      ),
      EarningsSummaryMetric(
        label: 'Pending',
        value: 'Rs 9.2k',
        icon: Icons.hourglass_bottom_rounded,
        accentColor: AppColors.accent,
      ),
      EarningsSummaryMetric(
        label: 'Settled',
        value: 'Rs 75.3k',
        icon: Icons.payments_rounded,
        accentColor: Color(0xFF38BDF8),
      ),
      EarningsSummaryMetric(
        label: 'Avg booking',
        value: 'Rs 1.33k',
        icon: Icons.receipt_long_rounded,
        accentColor: Color(0xFFFB7185),
      ),
    ],
    trendPoints: [
      EarningsTrendPoint(label: 'Mon', amount: 8000),
      EarningsTrendPoint(label: 'Tue', amount: 12000),
      EarningsTrendPoint(label: 'Wed', amount: 9500),
      EarningsTrendPoint(label: 'Thu', amount: 11000),
      EarningsTrendPoint(label: 'Fri', amount: 13000, isHighlighted: true),
      EarningsTrendPoint(label: 'Sat', amount: 16000),
      EarningsTrendPoint(label: 'Sun', amount: 15000),
    ],
    breakdownItems: [
      EarningsBreakdownItem(
        label: 'Green Valley Sports Arena',
        amountLabel: 'Rs 52,000',
        shareLabel: '62%',
        accentColor: AppColors.primary,
      ),
      EarningsBreakdownItem(
        label: 'Victory Box Cricket Arena',
        amountLabel: 'Rs 21,500',
        shareLabel: '25%',
        accentColor: AppColors.accent,
      ),
      EarningsBreakdownItem(
        label: 'Smash Indoor Courts',
        amountLabel: 'Rs 11,000',
        shareLabel: '13%',
        accentColor: Color(0xFF38BDF8),
      ),
    ],
    transactions: [
      EarningsTransactionItem(
        title: 'Apr 2, 2026 · Weekly settlement batch',
        subtitle: '12 bookings settled to primary bank account',
        amountLabel: 'Rs 15,000',
        statusLabel: 'Settled',
        accentColor: AppColors.primary,
      ),
      EarningsTransactionItem(
        title: 'Apr 1, 2026 · Evening football block',
        subtitle: '10 bookings · prime-time revenue',
        amountLabel: 'Rs 13,000',
        statusLabel: 'Settled',
        accentColor: AppColors.accent,
      ),
      EarningsTransactionItem(
        title: 'Mar 31, 2026 · Weekend carryover',
        subtitle: '9 bookings · payout queued',
        amountLabel: 'Rs 11,800',
        statusLabel: 'Pending payout',
        accentColor: Color(0xFF38BDF8),
      ),
    ],
  ),
  'This Month': EarningsPeriodData(
    totalEarnings: 'Rs 1,24,800',
    pendingPayout: 'Rs 12,700',
    completedPayout: 'Rs 1,12,100',
    averageBookingValue: 'Rs 1,380',
    bookingCountLabel: '91 bookings this month',
    payoutSummaryTitle: 'Monthly payout trend is ahead of target',
    payoutSummaryBody:
        'Football and weekend peak slots continue to generate the highest share of revenue.',
    metrics: [
      EarningsSummaryMetric(
        label: 'This month',
        value: 'Rs 1.24L',
        icon: Icons.calendar_month_rounded,
        accentColor: AppColors.primary,
      ),
      EarningsSummaryMetric(
        label: 'Pending',
        value: 'Rs 12.7k',
        icon: Icons.hourglass_bottom_rounded,
        accentColor: AppColors.accent,
      ),
      EarningsSummaryMetric(
        label: 'Settled',
        value: 'Rs 1.12L',
        icon: Icons.account_balance_wallet_rounded,
        accentColor: Color(0xFF38BDF8),
      ),
      EarningsSummaryMetric(
        label: 'Avg booking',
        value: 'Rs 1.38k',
        icon: Icons.receipt_long_rounded,
        accentColor: Color(0xFFFB7185),
      ),
    ],
    trendPoints: [
      EarningsTrendPoint(label: 'W1', amount: 24000),
      EarningsTrendPoint(label: 'W2', amount: 31500),
      EarningsTrendPoint(label: 'W3', amount: 28600),
      EarningsTrendPoint(label: 'W4', amount: 40700, isHighlighted: true),
    ],
    breakdownItems: [
      EarningsBreakdownItem(
        label: 'Football',
        amountLabel: 'Rs 71,000',
        shareLabel: '57%',
        accentColor: AppColors.primary,
      ),
      EarningsBreakdownItem(
        label: 'Box Cricket',
        amountLabel: 'Rs 33,800',
        shareLabel: '27%',
        accentColor: AppColors.accent,
      ),
      EarningsBreakdownItem(
        label: 'Badminton',
        amountLabel: 'Rs 20,000',
        shareLabel: '16%',
        accentColor: Color(0xFF38BDF8),
      ),
    ],
    transactions: [
      EarningsTransactionItem(
        title: 'Apr 2, 2026 · Monthly revenue checkpoint',
        subtitle: 'Growth up 12.5% over prior period',
        amountLabel: 'Rs 1,24,800',
        statusLabel: 'Tracking',
        accentColor: AppColors.primary,
      ),
      EarningsTransactionItem(
        title: 'Apr 1, 2026 · Payout sweep',
        subtitle: 'Bank settlement for 24 completed sessions',
        amountLabel: 'Rs 32,400',
        statusLabel: 'Settled',
        accentColor: AppColors.accent,
      ),
      EarningsTransactionItem(
        title: 'Mar 29, 2026 · Refund adjustments',
        subtitle: 'Two cancellations and fee reversals',
        amountLabel: 'Rs 2,100',
        statusLabel: 'Adjusted',
        accentColor: Color(0xFFFB7185),
      ),
    ],
  ),
  'This Year': EarningsPeriodData(
    totalEarnings: 'Rs 9,84,000',
    pendingPayout: 'Rs 41,500',
    completedPayout: 'Rs 9,42,500',
    averageBookingValue: 'Rs 1,420',
    bookingCountLabel: '693 bookings this year',
    payoutSummaryTitle: 'Annual momentum remains healthy',
    payoutSummaryBody:
        'Year-to-date earnings are being driven by strong weekend demand and consistent repeat players.',
    metrics: [
      EarningsSummaryMetric(
        label: 'This year',
        value: 'Rs 9.84L',
        icon: Icons.insights_rounded,
        accentColor: AppColors.primary,
      ),
      EarningsSummaryMetric(
        label: 'Pending',
        value: 'Rs 41.5k',
        icon: Icons.hourglass_bottom_rounded,
        accentColor: AppColors.accent,
      ),
      EarningsSummaryMetric(
        label: 'Settled',
        value: 'Rs 9.42L',
        icon: Icons.payments_rounded,
        accentColor: Color(0xFF38BDF8),
      ),
      EarningsSummaryMetric(
        label: 'Avg booking',
        value: 'Rs 1.42k',
        icon: Icons.receipt_long_rounded,
        accentColor: Color(0xFFFB7185),
      ),
    ],
    trendPoints: [
      EarningsTrendPoint(label: 'Q1', amount: 215000),
      EarningsTrendPoint(label: 'Q2', amount: 248000),
      EarningsTrendPoint(label: 'Q3', amount: 256000),
      EarningsTrendPoint(label: 'Q4', amount: 265000, isHighlighted: true),
    ],
    breakdownItems: [
      EarningsBreakdownItem(
        label: 'Green Valley Sports Arena',
        amountLabel: 'Rs 5.28L',
        shareLabel: '54%',
        accentColor: AppColors.primary,
      ),
      EarningsBreakdownItem(
        label: 'Victory Box Cricket Arena',
        amountLabel: 'Rs 2.46L',
        shareLabel: '25%',
        accentColor: AppColors.accent,
      ),
      EarningsBreakdownItem(
        label: 'Smash Indoor Courts',
        amountLabel: 'Rs 2.10L',
        shareLabel: '21%',
        accentColor: Color(0xFF38BDF8),
      ),
    ],
    transactions: [
      EarningsTransactionItem(
        title: 'FY checkpoint · Revenue overview',
        subtitle: '693 bookings completed across all venues',
        amountLabel: 'Rs 9,84,000',
        statusLabel: 'Healthy',
        accentColor: AppColors.primary,
      ),
      EarningsTransactionItem(
        title: 'Annual settlement reserve',
        subtitle: 'Pending payouts and adjustments in queue',
        amountLabel: 'Rs 41,500',
        statusLabel: 'Pending payout',
        accentColor: AppColors.accent,
      ),
      EarningsTransactionItem(
        title: 'Repeat player contribution',
        subtitle: '34 recurring customers generated steady revenue',
        amountLabel: 'Rs 2,18,000',
        statusLabel: 'Insight',
        accentColor: Color(0xFF38BDF8),
      ),
    ],
  ),
};
