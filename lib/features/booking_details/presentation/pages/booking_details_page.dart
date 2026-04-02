import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../my_bookings/presentation/models/booking_item.dart';

class BookingDetailsPage extends StatelessWidget {
  const BookingDetailsPage({super.key, this.booking});

  final BookingItem? booking;

  @override
  Widget build(BuildContext context) {
    final selectedBooking = booking;
    if (selectedBooking == null) {
      return const _MissingBookingDetailsContext();
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -70,
            child: AmbientOrb(
              diameter: 240,
              color: selectedBooking.accentColor,
            ),
          ),
          const Positioned(
            top: 260,
            left: -90,
            child: AmbientOrb(diameter: 210, color: AppColors.accent),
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
                      AppSpacing.xl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Header(
                          bookingId: selectedBooking.id,
                          onBack: () => context.pop(),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _StatusBanner(booking: selectedBooking),
                        const SizedBox(height: AppSpacing.lg),
                        _HeroSummaryCard(booking: selectedBooking),
                        const SizedBox(height: AppSpacing.lg),
                        _Section(
                          title: 'Booking information',
                          subtitle:
                              'Your selected venue, slot timing, and booking reference.',
                          child: _DetailsCard(booking: selectedBooking),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _Section(
                          title: 'Payment snapshot',
                          subtitle:
                              'This remains prototype-only, but the summary is ready for real payment mapping later.',
                          child: _PaymentCard(booking: selectedBooking),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _Section(
                          title: 'Booking timeline',
                          subtitle:
                              'Quick status context for when this booking was created and confirmed.',
                          child: _TimelineCard(booking: selectedBooking),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _Section(
                          title: 'Venue notes',
                          subtitle:
                              'Useful prep details and reminder copy for the selected venue.',
                          child: _VenueNotesCard(booking: selectedBooking),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _Section(
                          title: 'Help & actions',
                          subtitle:
                              'Support, reschedule, and cancel actions stay placeholder-only in this phase.',
                          child: _ActionCard(booking: selectedBooking),
                        ),
                      ],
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

class _Header extends StatelessWidget {
  const _Header({required this.bookingId, required this.onBack});

  final String bookingId;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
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
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Booking details',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Reference $bookingId',
                style: textTheme.bodyLarge?.copyWith(
                  color: AppColors.textMutedOnDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.booking});

  final BookingItem booking;

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(booking.status);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(_statusIcon(booking.status), color: color),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _statusHeadline(booking.status),
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _statusBody(booking.status),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
                    height: 1.45,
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

class _HeroSummaryCard extends StatelessWidget {
  const _HeroSummaryCard({required this.booking});

  final BookingItem booking;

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
              height: 180,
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
                        size: 42,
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
                          Colors.black.withValues(alpha: 0.68),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    left: AppSpacing.md,
                    child: _Pill(
                      label: booking.category,
                      backgroundColor: Colors.black.withValues(alpha: 0.42),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    right: AppSpacing.md,
                    child: _Pill(
                      label: _statusLabel(booking.status),
                      backgroundColor: _statusColor(
                        booking.status,
                      ).withValues(alpha: 0.92),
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
                Text(
                  booking.turfName,
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    const Icon(
                      Icons.place_outlined,
                      size: 18,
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
                      child: _Metric(
                        label: 'Date',
                        value: booking.bookingDateLabel,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _Metric(label: 'Slot', value: booking.slotLabel),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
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
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.textOnDark,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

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
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.booking});

  final BookingItem booking;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        children: [
          _KeyValueRow(label: 'Booking ID', value: booking.id),
          const SizedBox(height: AppSpacing.md),
          _KeyValueRow(label: 'Venue', value: booking.turfName),
          const SizedBox(height: AppSpacing.md),
          _KeyValueRow(label: 'Category', value: booking.category),
          const SizedBox(height: AppSpacing.md),
          _KeyValueRow(label: 'Location', value: booking.location),
          const SizedBox(height: AppSpacing.md),
          _KeyValueRow(label: 'Booking date', value: booking.bookingDateLabel),
          const SizedBox(height: AppSpacing.md),
          _KeyValueRow(label: 'Slot time', value: booking.slotLabel),
        ],
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.booking});

  final BookingItem booking;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return _Panel(
      child: Column(
        children: [
          _KeyValueRow(
            label: 'Payment status',
            value: _paymentStatusLabel(booking.status),
            valueColor: _statusColor(booking.status),
          ),
          const SizedBox(height: AppSpacing.md),
          _KeyValueRow(
            label: 'Amount summary',
            value: booking.amountPaid == 0
                ? 'INR 0'
                : 'INR ${_formatAmount(booking.amountPaid)}',
          ),
          const SizedBox(height: AppSpacing.md),
          const _KeyValueRow(
            label: 'Payment method',
            value: 'Online payment placeholder',
          ),
          const SizedBox(height: AppSpacing.md),
          const _KeyValueRow(
            label: 'Receipt',
            value: 'Invoice UI will connect later',
          ),
          const SizedBox(height: AppSpacing.lg),
          Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Final amount',
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                booking.amountPaid == 0
                    ? 'INR 0'
                    : 'INR ${_formatAmount(booking.amountPaid)}',
                style: textTheme.headlineSmall?.copyWith(
                  color: booking.amountPaid == 0
                      ? AppColors.textMutedOnDark
                      : AppColors.accent,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard({required this.booking});

  final BookingItem booking;

  @override
  Widget build(BuildContext context) {
    final timelineItems = <({String title, String value})>[
      (title: 'Created', value: _createdLabel(booking.status)),
      (title: 'Confirmed', value: _confirmedLabel(booking.status)),
      (title: 'Current state', value: _statusHeadline(booking.status)),
    ];

    return _Panel(
      child: Column(
        children: List<Widget>.generate(timelineItems.length, (index) {
          final item = timelineItems[index];
          return Padding(
            padding: EdgeInsets.only(
              bottom: index == timelineItems.length - 1 ? 0 : AppSpacing.md,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _KeyValueColumn(label: item.title, value: item.value),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _VenueNotesCard extends StatelessWidget {
  const _VenueNotesCard({required this.booking});

  final BookingItem booking;

  @override
  Widget build(BuildContext context) {
    final note = _venueNote(booking.category, booking.status);

    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoLine(icon: Icons.info_outline_rounded, text: note),
          const SizedBox(height: AppSpacing.md),
          const _InfoLine(
            icon: Icons.access_time_rounded,
            text:
                'Please arrive 15 minutes early for check-in, warm-up, and equipment setup.',
          ),
          const SizedBox(height: AppSpacing.md),
          const _InfoLine(
            icon: Icons.shield_outlined,
            text:
                'Venue rules, support workflows, and cancellation policy will be connected in a later backend phase.',
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.booking});

  final BookingItem booking;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () => _showPlaceholder(
              context,
              'Venue calling support will be connected in a later phase.',
            ),
            child: const Text('Call Venue'),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(
            onPressed: () => _showPlaceholder(
              context,
              'Support chat and help actions are placeholder-only for now.',
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textOnDark,
              side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: const Text('Need Help'),
          ),
          if (booking.status == BookingStatus.upcoming) ...[
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => _showPlaceholder(
                context,
                'Rescheduling will be added in a later phase.',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textOnDark,
                side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              ),
              child: const Text('Reschedule'),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => _showPlaceholder(
                context,
                'Cancellation flow is a placeholder in this phase.',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.danger,
                side: const BorderSide(color: AppColors.danger),
              ),
              child: const Text('Cancel Booking'),
            ),
          ],
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: child,
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textOnDark,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textMutedOnDark,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: textTheme.bodyLarge?.copyWith(
              color: valueColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _KeyValueColumn extends StatelessWidget {
  const _KeyValueColumn({required this.label, required this.value});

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
          style: textTheme.bodyLarge?.copyWith(
            color: AppColors.textOnDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 18),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textMutedOnDark,
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.backgroundColor});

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

class _MissingBookingDetailsContext extends StatelessWidget {
  const _MissingBookingDetailsContext();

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
                onPressed: () => context.pop(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.06),
                  foregroundColor: AppColors.textOnDark,
                ),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const Spacer(),
              Text(
                'No booking selected',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Open this screen from My Bookings so the selected booking summary can be passed in.',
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

void _showPlaceholder(BuildContext context, String message) {
  showPlaceholderMessage(context, message);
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

String _statusHeadline(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return 'Confirmed and upcoming';
    case BookingStatus.completed:
      return 'Session completed';
    case BookingStatus.cancelled:
      return 'Booking cancelled';
  }
}

String _statusBody(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return 'Your slot is secured and ready for game day.';
    case BookingStatus.completed:
      return 'This booking has been completed and is available for review.';
    case BookingStatus.cancelled:
      return 'This booking is inactive and remains visible for your history.';
  }
}

String _paymentStatusLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
    case BookingStatus.completed:
      return 'Paid';
    case BookingStatus.cancelled:
      return 'Refund status placeholder';
  }
}

String _createdLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return 'Booked recently through the current prototype flow';
    case BookingStatus.completed:
      return 'Created before the completed session date';
    case BookingStatus.cancelled:
      return 'Created before cancellation was requested';
  }
}

String _confirmedLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return 'Auto-confirmed after slot selection';
    case BookingStatus.completed:
      return 'Confirmed and later marked as completed';
    case BookingStatus.cancelled:
      return 'Confirmation existed before cancellation placeholder state';
  }
}

String _venueNote(String category, BookingStatus status) {
  if (status == BookingStatus.cancelled) {
    return 'This cancelled booking remains visible for reference only. Venue support actions are still placeholders.';
  }

  switch (category) {
    case 'Cricket':
      return 'Carry your own kit if needed and arrive early for net access or lane setup.';
    case 'Badminton':
      return 'Indoor court access usually opens shortly before the booked slot, so keep footwear and rackets ready.';
    default:
      return 'Turf access opens shortly before kickoff, and teams should plan a brief warm-up before the booked hour begins.';
  }
}

Color _statusColor(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return AppColors.primary;
    case BookingStatus.completed:
      return AppColors.accent;
    case BookingStatus.cancelled:
      return AppColors.danger;
  }
}

IconData _statusIcon(BookingStatus status) {
  switch (status) {
    case BookingStatus.upcoming:
      return Icons.event_available_rounded;
    case BookingStatus.completed:
      return Icons.task_alt_rounded;
    case BookingStatus.cancelled:
      return Icons.cancel_outlined;
  }
}

String _formatAmount(int amount) {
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
