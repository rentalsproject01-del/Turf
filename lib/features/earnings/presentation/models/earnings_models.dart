import 'package:flutter/material.dart';

class EarningsSummaryMetric {
  const EarningsSummaryMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accentColor;
}

class EarningsTrendPoint {
  const EarningsTrendPoint({
    required this.label,
    required this.amount,
    this.isHighlighted = false,
  });

  final String label;
  final double amount;
  final bool isHighlighted;
}

class EarningsBreakdownItem {
  const EarningsBreakdownItem({
    required this.label,
    required this.amountLabel,
    required this.shareLabel,
    required this.accentColor,
  });

  final String label;
  final String amountLabel;
  final String shareLabel;
  final Color accentColor;
}

class EarningsTransactionItem {
  const EarningsTransactionItem({
    required this.title,
    required this.subtitle,
    required this.amountLabel,
    required this.statusLabel,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final String amountLabel;
  final String statusLabel;
  final Color accentColor;
}

class EarningsPeriodData {
  const EarningsPeriodData({
    required this.totalEarnings,
    required this.pendingPayout,
    required this.completedPayout,
    required this.averageBookingValue,
    required this.bookingCountLabel,
    required this.payoutSummaryTitle,
    required this.payoutSummaryBody,
    required this.metrics,
    required this.trendPoints,
    required this.breakdownItems,
    required this.transactions,
  });

  final String totalEarnings;
  final String pendingPayout;
  final String completedPayout;
  final String averageBookingValue;
  final String bookingCountLabel;
  final String payoutSummaryTitle;
  final String payoutSummaryBody;
  final List<EarningsSummaryMetric> metrics;
  final List<EarningsTrendPoint> trendPoints;
  final List<EarningsBreakdownItem> breakdownItems;
  final List<EarningsTransactionItem> transactions;
}
