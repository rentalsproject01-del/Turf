import '../../../my_bookings/presentation/models/booking_item.dart';
import '../../../my_turf/presentation/models/managed_turf_item.dart';
import '../../../owner_bookings/presentation/state/local_owner_bookings_bridge.dart';
import '../data/earnings_mock_data.dart';
import '../models/earnings_models.dart';

class LocalEarningsRuntimeBridge {
  const LocalEarningsRuntimeBridge._();

  static EarningsPeriodData buildPeriodData({
    required String periodLabel,
    required List<BookingItem> sharedBookings,
    required List<ManagedTurfItem> managedTurfs,
    DateTime? now,
  }) {
    final seeded =
        earningsDataByPeriod[periodLabel] ?? earningsDataByPeriod.values.first;
    final anchor = _dateOnly(now ?? DateTime.now());
    final runtimeBookings =
        LocalOwnerBookingsBridge.filterSharedBookingsForManagedTurfs(
              sharedBookings: sharedBookings,
              managedTurfs: managedTurfs,
            )
            .where((booking) => booking.status != BookingStatus.cancelled)
            .where((booking) => booking.amountPaid > 0)
            .where(
              (booking) => _isBookingInPeriod(booking, periodLabel, anchor),
            )
            .toList(growable: false);

    if (runtimeBookings.isEmpty) {
      return seeded;
    }

    final runtimeTotal = runtimeBookings.fold<int>(
      0,
      (sum, booking) => sum + booking.amountPaid,
    );
    final runtimePending = runtimeBookings
        .where((booking) => booking.status == BookingStatus.upcoming)
        .fold<int>(0, (sum, booking) => sum + booking.amountPaid);
    final runtimeCompleted = runtimeBookings
        .where((booking) => booking.status == BookingStatus.completed)
        .fold<int>(0, (sum, booking) => sum + booking.amountPaid);

    final combinedTotal = _parseCurrency(seeded.totalEarnings) + runtimeTotal;
    final combinedPending =
        _parseCurrency(seeded.pendingPayout) + runtimePending;
    final combinedCompleted =
        _parseCurrency(seeded.completedPayout) + runtimeCompleted;
    final combinedBookingCount =
        _parseLeadingInt(seeded.bookingCountLabel) + runtimeBookings.length;
    final combinedAverage = combinedBookingCount == 0
        ? 0
        : (combinedTotal / combinedBookingCount).round();

    return EarningsPeriodData(
      totalEarnings: _formatCurrency(combinedTotal),
      pendingPayout: _formatCurrency(combinedPending),
      completedPayout: _formatCurrency(combinedCompleted),
      averageBookingValue: _formatCurrency(combinedAverage),
      bookingCountLabel: _bookingCountLabel(
        periodLabel: periodLabel,
        bookingCount: combinedBookingCount,
      ),
      payoutSummaryTitle: seeded.payoutSummaryTitle,
      payoutSummaryBody:
          '${seeded.payoutSummaryBody} Includes ${runtimeBookings.length} owner-visible runtime booking${runtimeBookings.length == 1 ? '' : 's'} in this period.',
      metrics: _buildMetrics(
        seededMetrics: seeded.metrics,
        combinedTotal: combinedTotal,
        combinedPending: combinedPending,
        combinedCompleted: combinedCompleted,
        combinedAverage: combinedAverage,
      ),
      trendPoints: seeded.trendPoints,
      breakdownItems: _mergeBreakdownItems(
        seededItems: seeded.breakdownItems,
        runtimeBookings: runtimeBookings,
        combinedTotal: combinedTotal,
      ),
      transactions: _mergeTransactions(
        seededTransactions: seeded.transactions,
        runtimeBookings: runtimeBookings,
      ),
    );
  }

  static List<EarningsSummaryMetric> _buildMetrics({
    required List<EarningsSummaryMetric> seededMetrics,
    required int combinedTotal,
    required int combinedPending,
    required int combinedCompleted,
    required int combinedAverage,
  }) {
    if (seededMetrics.length < 4) {
      return seededMetrics;
    }

    return <EarningsSummaryMetric>[
      EarningsSummaryMetric(
        label: seededMetrics[0].label,
        value: _formatCompactCurrency(combinedTotal),
        icon: seededMetrics[0].icon,
        accentColor: seededMetrics[0].accentColor,
      ),
      EarningsSummaryMetric(
        label: seededMetrics[1].label,
        value: _formatCompactCurrency(combinedPending),
        icon: seededMetrics[1].icon,
        accentColor: seededMetrics[1].accentColor,
      ),
      EarningsSummaryMetric(
        label: seededMetrics[2].label,
        value: _formatCompactCurrency(combinedCompleted),
        icon: seededMetrics[2].icon,
        accentColor: seededMetrics[2].accentColor,
      ),
      EarningsSummaryMetric(
        label: seededMetrics[3].label,
        value: _formatCompactCurrency(combinedAverage),
        icon: seededMetrics[3].icon,
        accentColor: seededMetrics[3].accentColor,
      ),
    ];
  }

  static List<EarningsBreakdownItem> _mergeBreakdownItems({
    required List<EarningsBreakdownItem> seededItems,
    required List<BookingItem> runtimeBookings,
    required int combinedTotal,
  }) {
    final runtimeByTurf = <String, int>{};
    final runtimeByCategory = <String, int>{};

    for (final booking in runtimeBookings) {
      runtimeByTurf.update(
        booking.turfName,
        (value) => value + booking.amountPaid,
        ifAbsent: () => booking.amountPaid,
      );
      runtimeByCategory.update(
        booking.category,
        (value) => value + booking.amountPaid,
        ifAbsent: () => booking.amountPaid,
      );
    }

    return seededItems
        .map((item) {
          final runtimeAmount =
              runtimeByTurf[item.label] ?? runtimeByCategory[item.label] ?? 0;
          final combinedAmount =
              _parseCurrency(item.amountLabel) + runtimeAmount;
          final share = combinedTotal == 0
              ? 0
              : ((combinedAmount / combinedTotal) * 100).round();

          return EarningsBreakdownItem(
            label: item.label,
            amountLabel: _formatCurrency(combinedAmount),
            shareLabel: '$share%',
            accentColor: item.accentColor,
          );
        })
        .toList(growable: false);
  }

  static List<EarningsTransactionItem> _mergeTransactions({
    required List<EarningsTransactionItem> seededTransactions,
    required List<BookingItem> runtimeBookings,
  }) {
    final runtimeTransactions = [...runtimeBookings]
      ..sort(_compareBookingsByMostRecent);

    final runtimeRows = runtimeTransactions
        .take(3)
        .map(_mapBookingToTransaction)
        .toList(growable: false);

    return <EarningsTransactionItem>[
      ...runtimeRows,
      ...seededTransactions,
    ].take(6).toList(growable: false);
  }

  static EarningsTransactionItem _mapBookingToTransaction(BookingItem booking) {
    final bookingDate = _parseBookingDate(booking.bookingDateLabel);
    final titleDate = bookingDate == null
        ? booking.bookingDateLabel
        : _formatDateLabel(bookingDate);

    return EarningsTransactionItem(
      title: '$titleDate - ${booking.turfName}',
      subtitle: '${booking.category} - ${booking.slotLabel}',
      amountLabel: _formatCurrency(booking.amountPaid),
      statusLabel: booking.status == BookingStatus.completed
          ? 'Settled locally'
          : 'Pending payout',
      accentColor: booking.accentColor,
    );
  }

  static int _compareBookingsByMostRecent(BookingItem a, BookingItem b) {
    final dateA = _parseBookingDate(a.bookingDateLabel);
    final dateB = _parseBookingDate(b.bookingDateLabel);

    if (dateA != null && dateB != null) {
      final dateComparison = dateB.compareTo(dateA);
      if (dateComparison != 0) {
        return dateComparison;
      }
    }

    return _slotStartMinutes(
      b.slotLabel,
    ).compareTo(_slotStartMinutes(a.slotLabel));
  }

  static bool _isBookingInPeriod(
    BookingItem booking,
    String periodLabel,
    DateTime anchor,
  ) {
    final bookingDate = _parseBookingDate(booking.bookingDateLabel);
    if (bookingDate == null) {
      return false;
    }

    final date = _dateOnly(bookingDate);
    switch (periodLabel) {
      case 'Today':
        return _isSameDay(date, anchor);
      case 'This Week':
        final startOfWeek = anchor.subtract(Duration(days: anchor.weekday - 1));
        final endOfWeek = startOfWeek.add(const Duration(days: 6));
        return !date.isBefore(startOfWeek) && !date.isAfter(endOfWeek);
      case 'This Month':
        return date.year == anchor.year && date.month == anchor.month;
      case 'This Year':
        return date.year == anchor.year;
      default:
        return true;
    }
  }

  static DateTime? _parseBookingDate(String label) {
    final cleaned = label
        .replaceAll('Â·', ' ')
        .replaceAll('·', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final withoutWeekday = cleaned.replaceFirst(
      RegExp(r'^[A-Za-z]{3},\s*'),
      '',
    );
    final match = RegExp(
      r'^([A-Za-z]{3})\s+(\d{1,2})(?:,\s*(\d{4}))?$',
    ).firstMatch(withoutWeekday);
    if (match == null) {
      return null;
    }

    final month = _monthNumber(match.group(1)!);
    final day = int.tryParse(match.group(2)!);
    final year = int.tryParse(match.group(3) ?? '') ?? DateTime.now().year;
    if (month == null || day == null) {
      return null;
    }

    return DateTime(year, month, day);
  }

  static int? _monthNumber(String value) {
    switch (value.toLowerCase()) {
      case 'jan':
        return DateTime.january;
      case 'feb':
        return DateTime.february;
      case 'mar':
        return DateTime.march;
      case 'apr':
        return DateTime.april;
      case 'may':
        return DateTime.may;
      case 'jun':
        return DateTime.june;
      case 'jul':
        return DateTime.july;
      case 'aug':
        return DateTime.august;
      case 'sep':
        return DateTime.september;
      case 'oct':
        return DateTime.october;
      case 'nov':
        return DateTime.november;
      case 'dec':
        return DateTime.december;
    }

    return null;
  }

  static int _slotStartMinutes(String slotLabel) {
    final match = RegExp(
      r'(\d{1,2}):(\d{2})\s*([AP]M)',
      caseSensitive: false,
    ).firstMatch(slotLabel);
    if (match == null) {
      return 0;
    }

    final rawHour = int.tryParse(match.group(1)!) ?? 0;
    final minute = int.tryParse(match.group(2)!) ?? 0;
    final meridiem = (match.group(3) ?? '').toUpperCase();
    var hour = rawHour % 12;
    if (meridiem == 'PM') {
      hour += 12;
    }

    return hour * 60 + minute;
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  static int _parseLeadingInt(String label) {
    final match = RegExp(r'(\d+)').firstMatch(label);
    return int.tryParse(match?.group(1) ?? '') ?? 0;
  }

  static int _parseCurrency(String label) {
    final cleaned = label
        .toLowerCase()
        .replaceAll('rs', '')
        .replaceAll(',', '')
        .trim();

    if (cleaned.endsWith('l')) {
      final value = double.tryParse(cleaned.substring(0, cleaned.length - 1));
      return value == null ? 0 : (value * 100000).round();
    }

    if (cleaned.endsWith('k')) {
      final value = double.tryParse(cleaned.substring(0, cleaned.length - 1));
      return value == null ? 0 : (value * 1000).round();
    }

    return int.tryParse(cleaned) ?? 0;
  }

  static String _bookingCountLabel({
    required String periodLabel,
    required int bookingCount,
  }) {
    final suffix = bookingCount == 1 ? 'booking' : 'bookings';

    switch (periodLabel) {
      case 'Today':
        return '$bookingCount $suffix today';
      case 'This Week':
        return '$bookingCount $suffix this week';
      case 'This Month':
        return '$bookingCount $suffix this month';
      case 'This Year':
        return '$bookingCount $suffix this year';
      default:
        return '$bookingCount $suffix';
    }
  }

  static String _formatCurrency(int amount) {
    return 'Rs ${_formatIndianNumber(amount)}';
  }

  static String _formatCompactCurrency(int amount) {
    if (amount >= 100000) {
      return 'Rs ${_trimTrailingZeroes((amount / 100000).toStringAsFixed(2))}L';
    }

    if (amount >= 1000) {
      return 'Rs ${_trimTrailingZeroes((amount / 1000).toStringAsFixed(1))}k';
    }

    return 'Rs $amount';
  }

  static String _trimTrailingZeroes(String value) {
    return value.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  static String _formatIndianNumber(int amount) {
    final sign = amount < 0 ? '-' : '';
    final digits = amount.abs().toString();

    if (digits.length <= 3) {
      return '$sign$digits';
    }

    final lastThree = digits.substring(digits.length - 3);
    var leading = digits.substring(0, digits.length - 3);
    final groups = <String>[];

    while (leading.length > 2) {
      groups.insert(0, leading.substring(leading.length - 2));
      leading = leading.substring(0, leading.length - 2);
    }

    if (leading.isNotEmpty) {
      groups.insert(0, leading);
    }

    return '$sign${groups.join(',')},$lastThree';
  }

  static String _formatDateLabel(DateTime date) {
    final month = switch (date.month) {
      DateTime.january => 'Jan',
      DateTime.february => 'Feb',
      DateTime.march => 'Mar',
      DateTime.april => 'Apr',
      DateTime.may => 'May',
      DateTime.june => 'Jun',
      DateTime.july => 'Jul',
      DateTime.august => 'Aug',
      DateTime.september => 'Sep',
      DateTime.october => 'Oct',
      DateTime.november => 'Nov',
      DateTime.december => 'Dec',
      _ => '',
    };

    return '$month ${date.day}, ${date.year}';
  }
}
