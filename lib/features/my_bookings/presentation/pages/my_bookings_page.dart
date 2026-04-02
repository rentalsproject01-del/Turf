import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/widgets/user_tab_scaffold.dart';
import '../models/booking_item.dart';
import '../state/local_booking_store.dart';

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  BookingStatus _selectedStatus = BookingStatus.upcoming;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: bookingStore,
      builder: (context, _) {
        final allBookings = bookingStore.bookings;
        final visibleBookings = bookingStore.bookingsForStatus(_selectedStatus);

        return UserTabScaffold(
          currentTab: UserShellTab.bookings,
          body: CustomScrollView(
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
                          Expanded(
                            child: Text(
                              'My bookings',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          _CountPill(label: '${allBookings.length} total'),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Upcoming and past games',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMutedOnDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SizedBox(
                        height: 42,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _StatusChip(
                              label:
                                  'Upcoming (${bookingStore.countFor(BookingStatus.upcoming)})',
                              isSelected:
                                  _selectedStatus == BookingStatus.upcoming,
                              onTap: () => _selectStatus(BookingStatus.upcoming),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _StatusChip(
                              label:
                                  'Completed (${bookingStore.countFor(BookingStatus.completed)})',
                              isSelected:
                                  _selectedStatus == BookingStatus.completed,
                              onTap: () =>
                                  _selectStatus(BookingStatus.completed),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _StatusChip(
                              label:
                                  'Cancelled (${bookingStore.countFor(BookingStatus.cancelled)})',
                              isSelected:
                                  _selectedStatus == BookingStatus.cancelled,
                              onTap: () =>
                                  _selectStatus(BookingStatus.cancelled),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        _sectionLabel(_selectedStatus, visibleBookings.length),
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
                      0,
                      AppSpacing.lg,
                      AppSpacing.xl,
                    ),
                    child: _EmptyState(
                      status: _selectedStatus,
                      onBrowseTap: () => context.go(RouteNames.userHome),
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
                      return _BookingCard(
                        booking: booking,
                        onTap: () =>
                            context.push(RouteNames.bookingDetails, extra: booking),
                      );
                    },
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _selectStatus(BookingStatus status) {
    setState(() {
      _selectedStatus = status;
    });
  }
}

class _CountPill extends StatelessWidget {
  const _CountPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: AppColors.textMutedOnDark,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : Colors.white.withValues(alpha: 0.06),
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: textTheme.labelLarge?.copyWith(
                color: isSelected ? Colors.white : AppColors.textOnDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking, required this.onTap});

  final BookingItem booking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(AppRadius.xl + 4),
            border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppRadius.xl + 4),
                ),
                child: SizedBox(
                  height: 136,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        booking.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                booking.accentColor.withValues(alpha: 0.45),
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
                              Colors.black.withValues(alpha: 0.08),
                              Colors.black.withValues(alpha: 0.62),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: AppSpacing.md,
                        left: AppSpacing.md,
                        child: _CardBadge(label: booking.category),
                      ),
                      Positioned(
                        top: AppSpacing.md,
                        right: AppSpacing.md,
                        child: _CardBadge(
                          label: _statusLabel(booking.status),
                          backgroundColor: _statusColor(booking.status),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.turfName,
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.textOnDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        const Icon(
                          Icons.place_outlined,
                          size: 16,
                          color: AppColors.textMutedOnDark,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            booking.location,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textMutedOnDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _InlineDetail(
                            icon: Icons.calendar_today_rounded,
                            text: booking.bookingDateLabel,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _InlineDetail(
                            icon: Icons.schedule_rounded,
                            text: booking.slotLabel,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Amount',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.textMutedOnDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                booking.amountPaid == 0
                                    ? '--'
                                    : '\u20B9${_formatAmount(booking.amountPaid)}',
                                style: textTheme.titleLarge?.copyWith(
                                  color: booking.status == BookingStatus.cancelled
                                      ? AppColors.textMutedOnDark
                                      : AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              booking.id,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.textMutedOnDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.sm,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceDarkAlt,
                                borderRadius: BorderRadius.circular(AppRadius.xl),
                              ),
                              child: Text(
                                'Details',
                                style: textTheme.labelLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}

class _InlineDetail extends StatelessWidget {
  const _InlineDetail({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceDarkAlt,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textOnDark),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardBadge extends StatelessWidget {
  const _CardBadge({
    required this.label,
    this.backgroundColor = Colors.black54,
  });

  final String label;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.status, required this.onBrowseTap});

  final BookingStatus status;
  final VoidCallback onBrowseTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(AppRadius.xl + 4),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                color: AppColors.primary,
                size: 36,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'No ${_statusLabel(status).toLowerCase()} bookings',
              style: textTheme.headlineSmall?.copyWith(
                color: AppColors.textOnDark,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              status == BookingStatus.upcoming
                  ? 'Book a turf to see it here.'
                  : 'Nothing to show right now.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textMutedOnDark,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (status == BookingStatus.upcoming)
              ElevatedButton(
                onPressed: onBrowseTap,
                child: const Text('Browse turfs'),
              ),
          ],
        ),
      ),
    );
  }
}

String _sectionLabel(BookingStatus status, int count) {
  final label = _statusLabel(status);
  return '$count $label booking${count == 1 ? '' : 's'}';
}

String _statusLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return 'Upcoming';
    case BookingStatus.completed:
      return 'Completed';
    case BookingStatus.cancelled:
      return 'Cancelled';
  }
}

Color _statusColor(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return AppColors.primary.withValues(alpha: 0.92);
    case BookingStatus.completed:
      return AppColors.accent.withValues(alpha: 0.92);
    case BookingStatus.cancelled:
      return AppColors.danger.withValues(alpha: 0.92);
  }
}

String _formatAmount(int amount) {
  if (amount == 0) {
    return '--';
  }

  final digits = amount.toString();
  final buffer = StringBuffer();

  for (var index = 0; index < digits.length; index++) {
    final reverseIndex = digits.length - index;
    buffer.write(digits[index]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write(',');
    }
  }

  return buffer.toString();
}
