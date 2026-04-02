import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../data/slot_selection_mock_data.dart';
import '../models/slot_selection_models.dart';

class SlotSelectionPage extends StatelessWidget {
  const SlotSelectionPage({super.key, this.args});

  final SlotSelectionPageArgs? args;

  @override
  Widget build(BuildContext context) {
    final selectionArgs = args;
    if (selectionArgs == null) {
      return const _MissingSlotSelectionContext();
    }

    return _SlotSelectionView(args: selectionArgs);
  }
}

class _SlotSelectionView extends StatefulWidget {
  const _SlotSelectionView({required this.args});

  final SlotSelectionPageArgs args;

  @override
  State<_SlotSelectionView> createState() => _SlotSelectionViewState();
}

class _SlotSelectionViewState extends State<_SlotSelectionView> {
  late final List<SlotDateOption> _dateOptions;
  late int _selectedDateIndex;
  String? _selectedSlotId;

  @override
  void initState() {
    super.initState();
    _dateOptions = buildMockSlotDateOptions(widget.args);
    _selectedDateIndex = _dateOptions.indexWhere((date) => date.isAvailable);
    if (_selectedDateIndex == -1) {
      _selectedDateIndex = 0;
    }
  }

  SlotDateOption get _selectedDate => _dateOptions[_selectedDateIndex];

  SlotTimeOption? get _selectedSlot {
    if (_selectedSlotId == null) {
      return null;
    }

    for (final slot in _selectedDate.slots) {
      if (slot.id == _selectedSlotId) {
        return slot;
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final selectedSlot = _selectedSlot;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: _BottomBookingBar(
        accentColor: args.accentColor,
        selectedDateLabel: _formatFullDate(_selectedDate.date),
        selectedSlot: selectedSlot,
        onContinue: selectedSlot == null ? null : _handleContinue,
      ),
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -70,
            child: AmbientOrb(diameter: 240, color: args.accentColor),
          ),
          const Positioned(
            top: 220,
            left: -100,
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
                      AppSpacing.xl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Header(
                          turfName: args.turfName,
                          onBack: () => context.pop(),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _TurfSummaryCard(args: args),
                        const SizedBox(height: AppSpacing.xl),
                        const _SectionHeader(
                          title: 'Pick a date',
                          subtitle:
                              'Available dates and slot volume update locally for this turf.',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SizedBox(
                          height: 112,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _dateOptions.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: AppSpacing.sm),
                            itemBuilder: (context, index) {
                              final date = _dateOptions[index];
                              final isSelected = index == _selectedDateIndex;

                              return _DateCard(
                                date: date,
                                isSelected: isSelected,
                                accentColor: args.accentColor,
                                onTap: date.isAvailable
                                    ? () => _selectDate(index)
                                    : null,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Row(
                          children: [
                            Expanded(
                              child: _SectionHeader(
                                title: 'Choose a slot',
                                subtitle:
                                    '${_selectedDate.availableCount} bookable options for ${_formatCompactDate(_selectedDate.date)}',
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(
                                  AppRadius.xl,
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Text(
                                args.category,
                                style: textTheme.labelLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        GridView.builder(
                          itemCount: _selectedDate.slots.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: AppSpacing.md,
                                mainAxisSpacing: AppSpacing.md,
                                childAspectRatio: 1.12,
                              ),
                          itemBuilder: (context, index) {
                            final slot = _selectedDate.slots[index];
                            final isSelected = slot.id == _selectedSlotId;

                            return _SlotCard(
                              slot: slot,
                              isSelected: isSelected,
                              accentColor: args.accentColor,
                              onTap: slot.isBookable
                                  ? () => _selectSlot(slot)
                                  : null,
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const _SlotLegend(),
                        const SizedBox(height: AppSpacing.xl),
                        _SelectionSummaryCard(
                          turfName: args.turfName,
                          bookingDate: _formatFullDate(_selectedDate.date),
                          selectedSlot: selectedSlot,
                          basePrice: args.pricePerHour,
                          accentColor: args.accentColor,
                        ),
                        const SizedBox(height: AppSpacing.xl + 84),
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

  void _selectDate(int index) {
    setState(() {
      _selectedDateIndex = index;

      if (!_selectedDate.slots.any((slot) => slot.id == _selectedSlotId)) {
        _selectedSlotId = null;
        return;
      }

      final currentSlot = _selectedSlot;
      if (currentSlot == null || !currentSlot.isBookable) {
        _selectedSlotId = null;
      }
    });
  }

  void _selectSlot(SlotTimeOption slot) {
    if (!slot.isBookable) {
      return;
    }

    setState(() {
      _selectedSlotId = slot.id;
    });
  }

  void _handleContinue() {
    final selectedSlot = _selectedSlot;
    if (selectedSlot == null) {
      return;
    }

    context.push(
      RouteNames.bookingConfirmation,
      extra: BookingConfirmationPageArgs(
        turfId: widget.args.turfId,
        turfName: widget.args.turfName,
        location: widget.args.location,
        category: widget.args.category,
        imageUrl: widget.args.imageUrl,
        accentColor: widget.args.accentColor,
        bookingDateLabel: _formatFullDate(_selectedDate.date),
        slotLabel: selectedSlot.label,
        slotPrice: selectedSlot.price,
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.turfName, required this.onBack});

  final String turfName;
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
                  'Step 1 of 3',
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.textMutedOnDark,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Select your slot',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                turfName,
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

class _TurfSummaryCard extends StatelessWidget {
  const _TurfSummaryCard({required this.args});

  final SlotSelectionPageArgs args;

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
              height: 156,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    args.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            args.accentColor.withValues(alpha: 0.42),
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
                          Colors.black.withValues(alpha: 0.62),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    left: AppSpacing.md,
                    child: _BadgeLabel(
                      label: args.category,
                      backgroundColor: Colors.black.withValues(alpha: 0.38),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    right: AppSpacing.md,
                    child: _BadgeLabel(
                      label: 'Instant confirm',
                      backgroundColor: args.accentColor.withValues(alpha: 0.88),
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
                  args.turfName,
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
                        args.location,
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
                    color: args.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(
                      color: args.accentColor.withValues(alpha: 0.22),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _PriceMetric(
                          label: 'Standard',
                          value: 'INR ${_formatAmount(args.pricePerHour)}',
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 36,
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                      Expanded(
                        child: _PriceMetric(
                          label: 'Peak',
                          value: 'INR ${_formatAmount(args.peakPricePerHour)}',
                          alignEnd: true,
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

class _PriceMetric extends StatelessWidget {
  const _PriceMetric({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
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
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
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

class _DateCard extends StatelessWidget {
  const _DateCard({
    required this.date,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  final SlotDateOption date;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onTap != null;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: 86,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: isSelected
                ? accentColor.withValues(alpha: 0.18)
                : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: isSelected
                  ? accentColor.withValues(alpha: 0.72)
                  : Colors.white.withValues(alpha: 0.08),
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: accentColor.withValues(alpha: 0.16),
                      blurRadius: 24,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _weekdayLabel(date.date),
                style: textTheme.bodyMedium?.copyWith(
                  color: isEnabled
                      ? AppColors.textMutedOnDark
                      : AppColors.textMutedOnDark.withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                date.date.day.toString(),
                style: textTheme.headlineSmall?.copyWith(
                  color: isEnabled
                      ? AppColors.textOnDark
                      : AppColors.textMutedOnDark.withValues(alpha: 0.55),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              if (date.isToday)
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                )
              else
                Text(
                  _monthLabel(date.date),
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.textMutedOnDark,
                    fontSize: 11,
                  ),
                ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                isEnabled ? '${date.availableCount} open' : 'Full',
                style: textTheme.labelLarge?.copyWith(
                  color: isEnabled
                      ? AppColors.textOnDark
                      : AppColors.danger.withValues(alpha: 0.72),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlotCard extends StatelessWidget {
  const _SlotCard({
    required this.slot,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  final SlotTimeOption slot;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isAvailable = slot.state == SlotAvailabilityState.available;
    final isFewLeft = slot.state == SlotAvailabilityState.fewLeft;
    final isDisabled = slot.state == SlotAvailabilityState.unavailable;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      accentColor.withValues(alpha: 0.24),
                      accentColor.withValues(alpha: 0.1),
                    ],
                  )
                : null,
            color: isSelected ? null : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: isSelected
                  ? accentColor.withValues(alpha: 0.82)
                  : isFewLeft
                  ? AppColors.accent.withValues(alpha: 0.5)
                  : isDisabled
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.white.withValues(alpha: 0.1),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      slot.label,
                      style: textTheme.titleLarge?.copyWith(
                        color: isDisabled
                            ? AppColors.textMutedOnDark.withValues(alpha: 0.7)
                            : AppColors.textOnDark,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Icon(Icons.check_circle_rounded, color: accentColor),
                ],
              ),
              const Spacer(),
              Text(
                'INR ${_formatAmount(slot.price)}',
                style: textTheme.headlineSmall?.copyWith(
                  color: isDisabled
                      ? AppColors.textMutedOnDark.withValues(alpha: 0.7)
                      : isSelected
                      ? accentColor
                      : AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: isDisabled
                      ? Colors.white.withValues(alpha: 0.04)
                      : isFewLeft
                      ? AppColors.accent.withValues(alpha: 0.14)
                      : AppColors.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                ),
                child: Text(
                  slot.note ?? _stateLabel(slot.state),
                  style: textTheme.labelLarge?.copyWith(
                    color: isDisabled
                        ? AppColors.textMutedOnDark
                        : isFewLeft
                        ? AppColors.accent
                        : AppColors.primary,
                    fontSize: 11,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                _stateLabel(slot.state),
                style: textTheme.bodyMedium?.copyWith(
                  color: isAvailable
                      ? AppColors.textMutedOnDark
                      : isFewLeft
                      ? AppColors.accent
                      : AppColors.danger.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlotLegend extends StatelessWidget {
  const _SlotLegend();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.sm,
      children: const [
        _LegendItem(
          label: 'Available',
          swatchColor: AppColors.primary,
          fillColor: Color(0x2220A155),
        ),
        _LegendItem(
          label: 'Few left',
          swatchColor: AppColors.accent,
          fillColor: Color(0x22F4B942),
        ),
        _LegendItem(
          label: 'Booked',
          swatchColor: AppColors.textMutedOnDark,
          fillColor: Color(0x14FFFFFF),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.label,
    required this.swatchColor,
    required this.fillColor,
  });

  final String label;
  final Color swatchColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(color: swatchColor.withValues(alpha: 0.82)),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textMutedOnDark),
        ),
      ],
    );
  }
}

class _SelectionSummaryCard extends StatelessWidget {
  const _SelectionSummaryCard({
    required this.turfName,
    required this.bookingDate,
    required this.selectedSlot,
    required this.basePrice,
    required this.accentColor,
  });

  final String turfName;
  final String bookingDate;
  final SlotTimeOption? selectedSlot;
  final int basePrice;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final subtotal = selectedSlot?.price ?? 0;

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
          Row(
            children: [
              Expanded(
                child: Text(
                  'Booking summary',
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                ),
                child: Text(
                  selectedSlot == null ? 'Awaiting slot' : 'Ready',
                  style: textTheme.labelLarge?.copyWith(
                    color: selectedSlot == null
                        ? AppColors.textMutedOnDark
                        : accentColor,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          _SummaryRow(label: 'Turf', value: turfName),
          const SizedBox(height: AppSpacing.md),
          _SummaryRow(label: 'Date', value: bookingDate),
          const SizedBox(height: AppSpacing.md),
          _SummaryRow(
            label: 'Slot',
            value: selectedSlot?.label ?? 'Select one available slot',
            valueColor: selectedSlot == null
                ? AppColors.textMutedOnDark
                : AppColors.textOnDark,
          ),
          const SizedBox(height: AppSpacing.lg),
          Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
          const SizedBox(height: AppSpacing.lg),
          _SummaryRow(
            label: 'Starting from',
            value: 'INR ${_formatAmount(basePrice)}',
          ),
          const SizedBox(height: AppSpacing.md),
          _SummaryRow(
            label: 'Selected slot subtotal',
            value: subtotal == 0 ? 'INR --' : 'INR ${_formatAmount(subtotal)}',
            valueColor: subtotal == 0 ? AppColors.textMutedOnDark : accentColor,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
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

class _BottomBookingBar extends StatelessWidget {
  const _BottomBookingBar({
    required this.accentColor,
    required this.selectedDateLabel,
    required this.selectedSlot,
    required this.onContinue,
  });

  final Color accentColor;
  final String selectedDateLabel;
  final SlotTimeOption? selectedSlot;
  final VoidCallback? onContinue;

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
                    selectedSlot == null
                        ? 'Choose one slot to continue'
                        : selectedDateLabel,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMutedOnDark,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    selectedSlot == null
                        ? 'No slot selected'
                        : '${selectedSlot!.label}  |  INR ${_formatAmount(selectedSlot!.price)}',
                    style: textTheme.titleLarge?.copyWith(
                      color: selectedSlot == null
                          ? AppColors.textMutedOnDark
                          : AppColors.textOnDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            SizedBox(
              width: 150,
              child: ElevatedButton(
                onPressed: onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  disabledBackgroundColor: Colors.white.withValues(alpha: 0.08),
                  disabledForegroundColor: AppColors.textMutedOnDark,
                ),
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeLabel extends StatelessWidget {
  const _BadgeLabel({required this.label, required this.backgroundColor});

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

class _MissingSlotSelectionContext extends StatelessWidget {
  const _MissingSlotSelectionContext();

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
                'No turf selected',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Open this screen from Turf Details so the booking summary can be passed in.',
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

String _weekdayLabel(DateTime date) {
  const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return labels[date.weekday - 1];
}

String _monthLabel(DateTime date) {
  const labels = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return labels[date.month - 1];
}

String _formatCompactDate(DateTime date) =>
    '${_weekdayLabel(date)}, ${_monthLabel(date)} ${date.day}';

String _formatFullDate(DateTime date) =>
    '${_weekdayLabel(date)}, ${_monthLabel(date)} ${date.day}';

String _stateLabel(SlotAvailabilityState state) {
  switch (state) {
    case SlotAvailabilityState.available:
      return 'Available';
    case SlotAvailabilityState.fewLeft:
      return 'Few left';
    case SlotAvailabilityState.unavailable:
      return 'Booked';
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
