import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../models/owner_booking_item.dart';

class OwnerBookingFilterChip extends StatelessWidget {
  const OwnerBookingFilterChip({
    super.key,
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

class OwnerBookingCard extends StatelessWidget {
  const OwnerBookingCard({
    super.key,
    required this.booking,
    required this.onTap,
    required this.onPrimaryActionTap,
    required this.onSecondaryActionTap,
  });

  final OwnerBookingItem booking;
  final VoidCallback onTap;
  final VoidCallback onPrimaryActionTap;
  final VoidCallback onSecondaryActionTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final statusPresentation = _statusAppearance(booking.status);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppRadius.xl + 4),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.customerName,
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.textOnDark,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          booking.phone,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMutedOnDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: statusPresentation.background,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      border: Border.all(color: statusPresentation.border),
                    ),
                    child: Text(
                      statusPresentation.label,
                      style: textTheme.labelLarge?.copyWith(
                        color: statusPresentation.foreground,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _InfoPill(
                    icon: Icons.sports_soccer_rounded,
                    label: booking.category,
                    accentColor: AppColors.primary,
                  ),
                  _InfoPill(
                    icon: Icons.confirmation_number_outlined,
                    label: booking.reference,
                    accentColor: AppColors.accent,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              _InfoRow(
                icon: Icons.storefront_outlined,
                label: booking.turfName,
              ),
              const SizedBox(height: AppSpacing.sm),
              _InfoRow(icon: Icons.place_outlined, label: booking.location),
              const SizedBox(height: AppSpacing.sm),
              _InfoRow(
                icon: Icons.calendar_month_rounded,
                label: booking.bookingDateLabel,
              ),
              const SizedBox(height: AppSpacing.sm),
              _InfoRow(
                icon: Icons.schedule_rounded,
                label: booking.slotTimeLabel,
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Amount',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textMutedOnDark,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            booking.amountLabel,
                            style: textTheme.titleLarge?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: Text(
                        booking.paymentStatusLabel,
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColors.textOnDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onSecondaryActionTap,
                      icon: const Icon(Icons.call_outlined, size: 18),
                      label: const Text('Contact'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.textOnDark,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onPrimaryActionTap,
                      icon: Icon(_primaryActionIcon(booking.status), size: 18),
                      label: Text(_primaryActionLabel(booking.status)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OwnerBookingsEmptyState extends StatelessWidget {
  const OwnerBookingsEmptyState({super.key, required this.filterLabel});

  final String filterLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 6),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.24),
                  AppColors.accent.withValues(alpha: 0.16),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: AppColors.textOnDark,
              size: 38,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'No $filterLabel bookings',
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textOnDark,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'When reservations match this filter, they will appear here for quick owner review.',
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.textMutedOnDark,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.icon,
    required this.label,
    required this.accentColor,
  });

  final IconData icon;
  final String label;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: accentColor),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.textOnDark),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        const SizedBox(width: 2),
        Icon(icon, size: 17, color: AppColors.textMutedOnDark),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            label,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.textOnDark),
          ),
        ),
      ],
    );
  }
}

_OwnerBookingStatusAppearance _statusAppearance(OwnerBookingStatus status) {
  switch (status) {
    case OwnerBookingStatus.upcoming:
      return _OwnerBookingStatusAppearance(
        label: 'Upcoming',
        foreground: AppColors.primary,
        background: AppColors.primary.withValues(alpha: 0.12),
        border: AppColors.primary.withValues(alpha: 0.36),
      );
    case OwnerBookingStatus.ongoing:
      return _OwnerBookingStatusAppearance(
        label: 'Ongoing',
        foreground: const Color(0xFF38BDF8),
        background: const Color(0xFF38BDF8).withValues(alpha: 0.1),
        border: const Color(0xFF38BDF8).withValues(alpha: 0.3),
      );
    case OwnerBookingStatus.completed:
      return _OwnerBookingStatusAppearance(
        label: 'Completed',
        foreground: AppColors.accent,
        background: AppColors.accent.withValues(alpha: 0.12),
        border: AppColors.accent.withValues(alpha: 0.32),
      );
    case OwnerBookingStatus.cancelled:
      return _OwnerBookingStatusAppearance(
        label: 'Cancelled',
        foreground: AppColors.danger,
        background: AppColors.danger.withValues(alpha: 0.1),
        border: AppColors.danger.withValues(alpha: 0.28),
      );
  }
}

String _primaryActionLabel(OwnerBookingStatus status) {
  switch (status) {
    case OwnerBookingStatus.upcoming:
      return 'Approve';
    case OwnerBookingStatus.ongoing:
      return 'Mark Done';
    case OwnerBookingStatus.completed:
      return 'View Note';
    case OwnerBookingStatus.cancelled:
      return 'Review';
  }
}

IconData _primaryActionIcon(OwnerBookingStatus status) {
  switch (status) {
    case OwnerBookingStatus.upcoming:
      return Icons.check_circle_outline_rounded;
    case OwnerBookingStatus.ongoing:
      return Icons.task_alt_rounded;
    case OwnerBookingStatus.completed:
      return Icons.visibility_outlined;
    case OwnerBookingStatus.cancelled:
      return Icons.info_outline_rounded;
  }
}

class _OwnerBookingStatusAppearance {
  const _OwnerBookingStatusAppearance({
    required this.label,
    required this.foreground,
    required this.background,
    required this.border,
  });

  final String label;
  final Color foreground;
  final Color background;
  final Color border;
}
