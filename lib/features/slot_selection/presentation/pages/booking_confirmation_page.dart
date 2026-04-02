import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../my_bookings/presentation/models/booking_item.dart';
import '../../../my_bookings/presentation/state/local_booking_store.dart';
import '../models/slot_selection_models.dart';

class BookingConfirmationPage extends StatefulWidget {
  const BookingConfirmationPage({super.key, this.args});

  final BookingConfirmationPageArgs? args;

  @override
  State<BookingConfirmationPage> createState() =>
      _BookingConfirmationPageState();
}

class _BookingConfirmationPageState extends State<BookingConfirmationPage> {
  BookingItem? _createdBooking;

  @override
  Widget build(BuildContext context) {
    final booking = widget.args;
    if (booking == null) {
      return const _MissingBookingContext();
    }

    final pricing = _ConfirmationPricing.fromSlotPrice(booking.slotPrice);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: _BottomConfirmationBar(
        totalAmount: pricing.total,
        onConfirm: () => _handleConfirm(context, booking, pricing.total),
      ),
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -80,
            child: AmbientOrb(diameter: 250, color: booking.accentColor),
          ),
          const Positioned(
            bottom: -100,
            left: -70,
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
                      AppSpacing.xl + 92,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Header(onBack: () => context.pop()),
                        const SizedBox(height: AppSpacing.lg),
                        _HeroReviewCard(booking: booking),
                        const SizedBox(height: AppSpacing.xl),
                        _InfoSection(
                          title: 'Booking details',
                          subtitle:
                              'Review the selected date and slot before confirming.',
                          child: _BookingDetailsCard(booking: booking),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _InfoSection(
                          title: 'Price breakdown',
                          subtitle:
                              'Fees are mock placeholders for this prototype flow.',
                          child: _PricingCard(pricing: pricing),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _InfoSection(
                          title: 'Before you confirm',
                          subtitle:
                              'This step creates a local mock booking only and does not place a real booking or payment.',
                          child: const _BookingNotesCard(),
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

  void _handleConfirm(
    BuildContext context,
    BookingConfirmationPageArgs bookingArgs,
    int totalAmount,
  ) {
    final createdBooking =
        _createdBooking ??
        bookingStore.createBooking(
          turfId: bookingArgs.turfId,
          turfName: bookingArgs.turfName,
          location: bookingArgs.location,
          category: bookingArgs.category,
          bookingDateLabel: bookingArgs.bookingDateLabel,
          slotLabel: bookingArgs.slotLabel,
          amountPaid: totalAmount,
          imageUrl: bookingArgs.imageUrl,
          accentColor: bookingArgs.accentColor,
        );

    _createdBooking ??= createdBooking;
    _showSuccessSheet(context, createdBooking);
  }

  void _showSuccessSheet(BuildContext context, BookingItem booking) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        return _SuccessSheet(
          booking: booking,
          onViewMyBookings: () {
            Navigator.of(sheetContext).pop();
            context.push(RouteNames.myBookings);
          },
          onBackHome: () {
            Navigator.of(sheetContext).pop();
            context.go(RouteNames.userHome);
          },
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack});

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
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Text(
                  'Step 2 of 3',
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.textMutedOnDark,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Review booking',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Everything looks ready for a final confirmation.',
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

class _HeroReviewCard extends StatelessWidget {
  const _HeroReviewCard({required this.booking});

  final BookingConfirmationPageArgs booking;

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
              height: 168,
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
                            booking.accentColor.withValues(alpha: 0.42),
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
                    child: _PillBadge(
                      label: booking.category,
                      backgroundColor: Colors.black.withValues(alpha: 0.4),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    right: AppSpacing.md,
                    child: _PillBadge(
                      label: 'Final review',
                      backgroundColor: booking.accentColor.withValues(
                        alpha: 0.9,
                      ),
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
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: booking.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(
                      color: booking.accentColor.withValues(alpha: 0.24),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _MetricTile(
                          icon: Icons.calendar_today_rounded,
                          label: 'Date',
                          value: booking.bookingDateLabel,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _MetricTile(
                          icon: Icons.schedule_rounded,
                          label: 'Slot',
                          value: booking.slotLabel,
                        ),
                      ),
                    ],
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

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Icon(icon, color: AppColors.textOnDark, size: 18),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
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
        ),
      ],
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({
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

class _BookingDetailsCard extends StatelessWidget {
  const _BookingDetailsCard({required this.booking});

  final BookingConfirmationPageArgs booking;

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
      child: Column(
        children: [
          _DetailRow(label: 'Venue', value: booking.turfName),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(label: 'Category', value: booking.category),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(label: 'Location', value: booking.location),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(label: 'Date', value: booking.bookingDateLabel),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(label: 'Time slot', value: booking.slotLabel),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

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
              color: AppColors.textOnDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _PricingCard extends StatelessWidget {
  const _PricingCard({required this.pricing});

  final _ConfirmationPricing pricing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          _DetailRow(
            label: 'Slot subtotal',
            value: 'INR ${_formatAmount(pricing.subtotal)}',
          ),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(
            label: 'Convenience fee',
            value: 'INR ${_formatAmount(pricing.convenienceFee)}',
          ),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(
            label: 'Platform fee',
            value: 'INR ${_formatAmount(pricing.platformFee)}',
          ),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(
            label: 'Taxes',
            value: 'INR ${_formatAmount(pricing.taxes)}',
          ),
          const SizedBox(height: AppSpacing.lg),
          Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Total amount',
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                'INR ${_formatAmount(pricing.total)}',
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.accent,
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

class _BookingNotesCard extends StatelessWidget {
  const _BookingNotesCard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _NoteRow(
            icon: Icons.info_outline_rounded,
            text:
                'This confirmation creates a runtime-only mock booking entry. Nothing is persisted beyond the current app session.',
          ),
          const SizedBox(height: AppSpacing.md),
          _NoteRow(
            icon: Icons.verified_user_outlined,
            text:
                'Venue rules, cancellations, and payment logic will be connected in a later backend phase.',
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.gpp_good_outlined,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'By tapping confirm, you are adding a local mock booking that appears in My Bookings right away.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
                    height: 1.55,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NoteRow extends StatelessWidget {
  const _NoteRow({required this.icon, required this.text});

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

class _BottomConfirmationBar extends StatelessWidget {
  const _BottomConfirmationBar({
    required this.totalAmount,
    required this.onConfirm,
  });

  final int totalAmount;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: AppColors.backgroundDark,
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prototype total',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMutedOnDark,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'INR ${_formatAmount(totalAmount)}',
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.textOnDark,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            SizedBox(
              width: 174,
              child: ElevatedButton(
                onPressed: onConfirm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                child: const Text('Confirm Booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessSheet extends StatelessWidget {
  const _SuccessSheet({
    required this.booking,
    required this.onViewMyBookings,
    required this.onBackHome,
  });

  final BookingItem booking;
  final VoidCallback onViewMyBookings;
  final VoidCallback onBackHome;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        decoration: const BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl + 8),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                  size: 46,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: Text(
                'Booking confirmed',
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Center(
              child: Text(
                'A runtime-only booking has been added to My Bookings for this session.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMutedOnDark,
                  height: 1.55,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(AppRadius.xl),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Column(
                children: [
                  _DetailRow(label: 'Reference', value: booking.id),
                  const SizedBox(height: AppSpacing.md),
                  _DetailRow(label: 'Venue', value: booking.turfName),
                  const SizedBox(height: AppSpacing.md),
                  _DetailRow(label: 'Date', value: booking.bookingDateLabel),
                  const SizedBox(height: AppSpacing.md),
                  _DetailRow(label: 'Slot', value: booking.slotLabel),
                  const SizedBox(height: AppSpacing.md),
                  _DetailRow(
                    label: 'Total',
                    value: 'INR ${_formatAmount(booking.amountPaid)}',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton(
              onPressed: onViewMyBookings,
              child: const Text('View My Bookings'),
            ),
            const SizedBox(height: AppSpacing.sm),
            ElevatedButton(
              onPressed: onBackHome,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.08),
                foregroundColor: AppColors.textOnDark,
              ),
              child: const Text('Back to Home'),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textOnDark,
                side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              ),
              child: const Text('Stay on Review'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PillBadge extends StatelessWidget {
  const _PillBadge({required this.label, required this.backgroundColor});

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

class _MissingBookingContext extends StatelessWidget {
  const _MissingBookingContext();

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
                'No booking summary found',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Open this screen from Slot Selection so the booking details are passed in correctly.',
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

class _ConfirmationPricing {
  const _ConfirmationPricing({
    required this.subtotal,
    required this.convenienceFee,
    required this.platformFee,
    required this.taxes,
  });

  factory _ConfirmationPricing.fromSlotPrice(int slotPrice) {
    const convenienceFee = 49;
    const platformFee = 29;
    final taxes = ((slotPrice + convenienceFee + platformFee) * 0.05).round();

    return _ConfirmationPricing(
      subtotal: slotPrice,
      convenienceFee: convenienceFee,
      platformFee: platformFee,
      taxes: taxes,
    );
  }

  final int subtotal;
  final int convenienceFee;
  final int platformFee;
  final int taxes;

  int get total => subtotal + convenienceFee + platformFee + taxes;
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
