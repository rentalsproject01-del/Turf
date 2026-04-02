import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../models/manage_slots_models.dart';

class ManageSlotDateChip extends StatelessWidget {
  const ManageSlotDateChip({
    super.key,
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final ManageSlotDateOption option;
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
          width: 92,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.md,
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
          child: Column(
            children: [
              Text(
                option.shortLabel,
                style: textTheme.titleLarge?.copyWith(
                  color: isSelected ? Colors.white : AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                option.label,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.92)
                      : AppColors.textMutedOnDark,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ManageSlotTile extends StatelessWidget {
  const ManageSlotTile({
    super.key,
    required this.slot,
    required this.isSelected,
    required this.onTap,
  });

  final ManageSlotItem slot;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final appearance = _statusAppearance(slot.status, isSelected: isSelected);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: appearance.background,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: appearance.border),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: appearance.border.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      slot.timeLabel,
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.textOnDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _LegendDot(color: appearance.foreground),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                appearance.label,
                style: textTheme.labelLarge?.copyWith(
                  color: appearance.foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                slot.note,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMutedOnDark,
                  height: 1.45,
                ),
              ),
              if (isSelected) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Selected for quick action',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class StatusLegend extends StatelessWidget {
  const StatusLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 2),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: const [
          _LegendRow(
            label: 'Available',
            note: 'Open and ready for booking requests',
            color: AppColors.primary,
          ),
          SizedBox(height: AppSpacing.md),
          _LegendRow(
            label: 'Booked',
            note: 'Reserved by a player and locked visually',
            color: AppColors.accent,
          ),
          SizedBox(height: AppSpacing.md),
          _LegendRow(
            label: 'Blocked',
            note: 'Held by the owner for maintenance or buffer time',
            color: AppColors.danger,
          ),
          SizedBox(height: AppSpacing.md),
          _LegendRow(
            label: 'Peak',
            note: 'High-demand slot with premium pricing visibility',
            color: Color(0xFF38BDF8),
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.label,
    required this.note,
    required this.color,
  });

  final String label;
  final String note;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _LegendDot(color: color),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.titleMedium?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                note,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMutedOnDark,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      margin: const EdgeInsets.only(top: 3),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
    );
  }
}

_SlotStatusAppearance _statusAppearance(
  ManageSlotStatus status, {
  required bool isSelected,
}) {
  switch (status) {
    case ManageSlotStatus.available:
      return _SlotStatusAppearance(
        label: 'Available',
        foreground: AppColors.primary,
        background: isSelected
            ? AppColors.primary.withValues(alpha: 0.18)
            : AppColors.primary.withValues(alpha: 0.08),
        border: AppColors.primary.withValues(alpha: 0.45),
      );
    case ManageSlotStatus.booked:
      return _SlotStatusAppearance(
        label: 'Booked',
        foreground: AppColors.accent,
        background: AppColors.accent.withValues(alpha: 0.08),
        border: AppColors.accent.withValues(alpha: 0.35),
      );
    case ManageSlotStatus.blocked:
      return _SlotStatusAppearance(
        label: 'Blocked',
        foreground: AppColors.danger,
        background: AppColors.danger.withValues(alpha: 0.08),
        border: AppColors.danger.withValues(alpha: 0.28),
      );
    case ManageSlotStatus.peak:
      return _SlotStatusAppearance(
        label: 'Peak',
        foreground: const Color(0xFF38BDF8),
        background: const Color(0xFF38BDF8).withValues(alpha: 0.09),
        border: const Color(0xFF38BDF8).withValues(alpha: 0.35),
      );
  }
}

class _SlotStatusAppearance {
  const _SlotStatusAppearance({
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
