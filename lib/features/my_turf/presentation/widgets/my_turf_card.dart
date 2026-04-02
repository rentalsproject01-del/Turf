import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../models/managed_turf_item.dart';

class MyTurfCard extends StatelessWidget {
  const MyTurfCard({
    super.key,
    required this.turf,
    required this.onTap,
    required this.onEditTap,
    required this.onManageTap,
  });

  final ManagedTurfItem turf;
  final VoidCallback onTap;
  final VoidCallback onEditTap;
  final VoidCallback onManageTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final statusConfig = _statusPresentation(turf.status);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppRadius.xl + 4),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 26,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppRadius.xl + 4),
                ),
                child: SizedBox(
                  height: 196,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        turf.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                turf.accentColor.withValues(alpha: 0.48),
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
                              Colors.black.withValues(alpha: 0.68),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: AppSpacing.md,
                        left: AppSpacing.md,
                        child: _OverlayPill(
                          label: turf.category,
                          accentColor: turf.accentColor,
                        ),
                      ),
                      Positioned(
                        top: AppSpacing.md,
                        right: AppSpacing.md,
                        child: _OverlayPill(
                          label: turf.rating.toStringAsFixed(1),
                          icon: Icons.star_rounded,
                          accentColor: AppColors.accent,
                        ),
                      ),
                      Positioned(
                        left: AppSpacing.md,
                        right: AppSpacing.md,
                        bottom: AppSpacing.md,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    turf.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.headlineSmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                _StatusChip(status: turf.status),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              turf.location,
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
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        _InfoPill(
                          icon: Icons.payments_outlined,
                          label:
                              'Rs ${turf.basePricePerHour.toStringAsFixed(0)}/hour',
                          accentColor: AppColors.primary,
                        ),
                        _InfoPill(
                          icon: Icons.calendar_month_rounded,
                          label: '${turf.todayBookingsCount} bookings today',
                          accentColor: turf.accentColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: statusConfig.background,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                        border: Border.all(color: statusConfig.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            turf.occupancyLabel,
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.textOnDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            turf.openHoursLabel,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textMutedOnDark,
                              height: 1.5,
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
                            onPressed: onEditTap,
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            label: const Text('Edit'),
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
                            onPressed: onManageTap,
                            icon: const Icon(Icons.tune_rounded, size: 18),
                            label: const Text('Manage'),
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
            ],
          ),
        ),
      ),
    );
  }
}

class _OverlayPill extends StatelessWidget {
  const _OverlayPill({
    required this.label,
    required this.accentColor,
    this.icon,
  });

  final String label;
  final Color accentColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: accentColor.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: accentColor),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            label,
            style: textTheme.labelLarge?.copyWith(
              color: Colors.white,
              fontSize: 12,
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

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final ManagedTurfStatus status;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final config = _statusPresentation(status);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: config.background,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: config.border),
      ),
      child: Text(
        config.label,
        style: textTheme.labelLarge?.copyWith(color: config.foreground),
      ),
    );
  }
}

_StatusPresentation _statusPresentation(ManagedTurfStatus status) {
  switch (status) {
    case ManagedTurfStatus.active:
      return _StatusPresentation(
        label: 'Active',
        foreground: AppColors.textOnDark,
        background: AppColors.primary.withValues(alpha: 0.16),
        border: AppColors.primary.withValues(alpha: 0.42),
      );
    case ManagedTurfStatus.maintenance:
      return _StatusPresentation(
        label: 'Maintenance',
        foreground: AppColors.textOnDark,
        background: AppColors.accent.withValues(alpha: 0.14),
        border: AppColors.accent.withValues(alpha: 0.34),
      );
    case ManagedTurfStatus.inactive:
      return _StatusPresentation(
        label: 'Inactive',
        foreground: AppColors.textMutedOnDark,
        background: Colors.white.withValues(alpha: 0.06),
        border: Colors.white.withValues(alpha: 0.12),
      );
  }
}

class _StatusPresentation {
  const _StatusPresentation({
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
