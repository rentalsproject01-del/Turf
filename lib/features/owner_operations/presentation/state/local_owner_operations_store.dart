import 'dart:collection';

import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../manage_slots/presentation/data/manage_slots_mock_data.dart';
import '../../../manage_slots/presentation/models/manage_slots_models.dart';
import '../../../my_turf/presentation/data/my_turf_mock_data.dart';
import '../../../my_turf/presentation/models/managed_turf_item.dart';
import '../../../owner_dashboard/presentation/models/owner_dashboard_models.dart';

final LocalOwnerOperationsStore ownerOperationsStore =
    LocalOwnerOperationsStore._seeded();

class LocalOwnerOperationsStore extends ChangeNotifier {
  LocalOwnerOperationsStore._({
    required List<_OwnerTurfRuntime> turfs,
    required List<ManageSlotDateOption> dateOptions,
  }) : _turfs = turfs,
       _dateOptions = List<ManageSlotDateOption>.unmodifiable(dateOptions);

  factory LocalOwnerOperationsStore._seeded() {
    final seededTurfs = <_OwnerTurfRuntime>[];

    for (var index = 0; index < managedTurfItems.length; index += 1) {
      final turf = managedTurfItems[index];
      seededTurfs.add(
        _OwnerTurfRuntime(
          id: turf.id,
          name: turf.name,
          location: turf.location,
          category: turf.category,
          rating: turf.rating,
          basePricePerHour: turf.basePricePerHour,
          status: turf.status,
          imageUrl: turf.imageUrl,
          accentColor: turf.accentColor,
          slotsByDate: _seedSlotsForTurf(turf),
        ),
      );
    }

    return LocalOwnerOperationsStore._(
      turfs: seededTurfs,
      dateOptions: manageSlotDateOptions,
    );
  }

  final List<_OwnerTurfRuntime> _turfs;
  final List<ManageSlotDateOption> _dateOptions;

  UnmodifiableListView<ManageSlotDateOption> get dateOptions =>
      UnmodifiableListView(_dateOptions);

  UnmodifiableListView<ManagedTurfItem> get managedTurfs =>
      UnmodifiableListView(
        _turfs.map(_buildManagedTurfItem).toList(growable: false),
      );

  int get managedTurfCount => _turfs.length;

  int get activeTurfCount =>
      _turfs.where((turf) => turf.status == ManagedTurfStatus.active).length;

  int get maintenanceTurfCount => _turfs
      .where((turf) => turf.status == ManagedTurfStatus.maintenance)
      .length;

  int get inactiveTurfCount =>
      _turfs.where((turf) => turf.status == ManagedTurfStatus.inactive).length;

  int get totalTodayAvailableSlots => _aggregateCounts(todayDateId).available;

  int get totalTodayBookedSlots => _aggregateCounts(todayDateId).booked;

  int get totalTodayBlockedSlots => _aggregateCounts(todayDateId).blocked;

  int get totalTodayPeakSlots => _aggregateCounts(todayDateId).peak;

  String get todayDateId => _dateOptions.isEmpty ? '' : _dateOptions.first.id;

  ManagedTurfItem? turfById(String turfId) {
    final turf = _findTurf(turfId);
    if (turf == null) {
      return null;
    }

    return _buildManagedTurfItem(turf);
  }

  ManageSlotsPageArgs? manageSlotsArgsForId(String turfId) {
    final turf = _findTurf(turfId);
    if (turf == null) {
      return null;
    }

    return ManageSlotsPageArgs(
      turfId: turf.id,
      turfName: turf.name,
      location: turf.location,
      category: turf.category,
      basePricePerHour: turf.basePricePerHour,
      imageUrl: turf.imageUrl,
      accentColor: turf.accentColor,
    );
  }

  List<ManageSlotItem> slotsFor({
    required String turfId,
    required String dateId,
  }) {
    final turf = _findTurf(turfId);
    if (turf == null) {
      return const <ManageSlotItem>[];
    }

    final slots = turf.slotsByDate[dateId] ?? const <ManageSlotItem>[];
    return _cloneSlots(slots);
  }

  bool saveSlotsForDates({
    required String turfId,
    required Map<String, List<ManageSlotItem>> slotsByDate,
  }) {
    if (slotsByDate.isEmpty) {
      return false;
    }

    final turf = _findTurf(turfId);
    if (turf == null) {
      return false;
    }

    for (final entry in slotsByDate.entries) {
      turf.slotsByDate[entry.key] = _cloneSlots(entry.value);
    }

    notifyListeners();
    return true;
  }

  List<OwnerDashboardStat> get dashboardStats {
    return <OwnerDashboardStat>[
      OwnerDashboardStat(
        label: 'Managed Venues',
        value: '$managedTurfCount',
        icon: Icons.storefront_rounded,
        iconColor: AppColors.primary,
        gradientColors: const <Color>[
          Color(0x3322C55E),
          Color(0x1A1F8A4C),
          AppColors.surfaceDarkAlt,
        ],
      ),
      OwnerDashboardStat(
        label: 'Open Slots Today',
        value: '$totalTodayAvailableSlots',
        icon: Icons.event_available_rounded,
        iconColor: const Color(0xFF38BDF8),
        gradientColors: const <Color>[
          Color(0x2238BDF8),
          Color(0x1A22C55E),
          AppColors.surfaceDarkAlt,
        ],
      ),
      OwnerDashboardStat(
        label: 'Booked Today',
        value: '$totalTodayBookedSlots',
        icon: Icons.calendar_month_rounded,
        iconColor: AppColors.accent,
        gradientColors: const <Color>[
          Color(0x33F4B942),
          Color(0x1A22C55E),
          AppColors.surfaceDarkAlt,
        ],
      ),
      OwnerDashboardStat(
        label: 'Blocked Windows',
        value: '$totalTodayBlockedSlots',
        icon: Icons.block_rounded,
        iconColor: AppColors.danger,
        gradientColors: const <Color>[
          Color(0x33EF4444),
          Color(0x1A7F1D1D),
          AppColors.surfaceDarkAlt,
        ],
      ),
    ];
  }

  OwnerAvailabilitySnapshot get availabilitySnapshot {
    final counts = _aggregateCounts(todayDateId);
    final committedSlots = counts.booked + counts.blocked + counts.peak;
    final committedPercentage = counts.total == 0
        ? 0
        : ((committedSlots / counts.total) * 100).round();

    return OwnerAvailabilitySnapshot(
      openSlotsLabel:
          '$totalTodayAvailableSlots open slots across $managedTurfCount venues',
      peakWindowLabel: '$totalTodayPeakSlots peak windows flagged locally',
      utilizationLabel: '$committedPercentage% of today committed',
    );
  }

  OwnerManagedTurfPreview? get primaryManagedTurfPreview {
    if (_turfs.isEmpty) {
      return null;
    }

    final turf = _turfs.first;
    final counts = _countsFor(turf.id, todayDateId);

    return OwnerManagedTurfPreview(
      name: turf.name,
      location: turf.location,
      surfaceLabel: '${turf.category} - ${_statusLabel(turf.status)}',
      openHours:
          '${counts.available} open, ${counts.blocked} blocked, ${counts.peak} peak windows today',
      imageUrl: turf.imageUrl,
    );
  }

  _OwnerTurfRuntime? _findTurf(String turfId) {
    for (final turf in _turfs) {
      if (turf.id == turfId) {
        return turf;
      }
    }

    return null;
  }

  ManagedTurfItem _buildManagedTurfItem(_OwnerTurfRuntime turf) {
    final counts = _countsFor(turf.id, todayDateId);
    final committedSlots = counts.booked + counts.blocked + counts.peak;
    final committedPercentage = counts.total == 0
        ? 0
        : ((committedSlots / counts.total) * 100).round();

    return ManagedTurfItem(
      id: turf.id,
      name: turf.name,
      location: turf.location,
      category: turf.category,
      rating: turf.rating,
      basePricePerHour: turf.basePricePerHour,
      status: turf.status,
      todayBookingsCount: counts.booked,
      occupancyLabel: _occupancyLabelFor(turf, counts, committedPercentage),
      imageUrl: turf.imageUrl,
      accentColor: turf.accentColor,
      openHoursLabel: _openHoursLabelFor(turf, counts),
    );
  }

  _SlotCounts _countsFor(String turfId, String dateId) {
    final turf = _findTurf(turfId);
    if (turf == null) {
      return const _SlotCounts();
    }

    final slots = turf.slotsByDate[dateId] ?? const <ManageSlotItem>[];
    return _SlotCounts.fromSlots(slots);
  }

  _SlotCounts _aggregateCounts(String dateId) {
    var available = 0;
    var booked = 0;
    var blocked = 0;
    var peak = 0;

    for (final turf in _turfs) {
      final counts = _SlotCounts.fromSlots(
        turf.slotsByDate[dateId] ?? const <ManageSlotItem>[],
      );
      available += counts.available;
      booked += counts.booked;
      blocked += counts.blocked;
      peak += counts.peak;
    }

    return _SlotCounts(
      available: available,
      booked: booked,
      blocked: blocked,
      peak: peak,
    );
  }

  String _occupancyLabelFor(
    _OwnerTurfRuntime turf,
    _SlotCounts counts,
    int committedPercentage,
  ) {
    switch (turf.status) {
      case ManagedTurfStatus.active:
        return '$committedPercentage% of today committed';
      case ManagedTurfStatus.maintenance:
        return '${counts.blocked} local blocks, ${counts.available} slots still open';
      case ManagedTurfStatus.inactive:
        return '${counts.blocked} slots held while venue stays inactive';
    }
  }

  String _openHoursLabelFor(_OwnerTurfRuntime turf, _SlotCounts counts) {
    switch (turf.status) {
      case ManagedTurfStatus.active:
        return '${counts.available} open slots and ${counts.peak} peak windows today';
      case ManagedTurfStatus.maintenance:
        return 'Maintenance mode with ${counts.blocked} blocked windows today';
      case ManagedTurfStatus.inactive:
        return 'Runtime-only inactive state with local slot holds in place';
    }
  }

  static String _statusLabel(ManagedTurfStatus status) {
    switch (status) {
      case ManagedTurfStatus.active:
        return 'Active';
      case ManagedTurfStatus.maintenance:
        return 'Maintenance';
      case ManagedTurfStatus.inactive:
        return 'Inactive';
    }
  }

  static List<ManageSlotItem> _cloneSlots(List<ManageSlotItem> slots) {
    return slots.map((slot) => slot.copyWith()).toList(growable: false);
  }

  static Map<String, List<ManageSlotItem>> _seedSlotsForTurf(
    ManagedTurfItem turf,
  ) {
    final seeded = <String, List<ManageSlotItem>>{};

    for (final entry in manageSlotsByDate.entries) {
      seeded[entry.key] = _cloneSlots(entry.value);
    }

    switch (turf.status) {
      case ManagedTurfStatus.active:
        return seeded;
      case ManagedTurfStatus.maintenance:
        for (final dateId in seeded.keys) {
          seeded[dateId] = _applyFirstMatchingStatus(
            seeded[dateId] ?? const <ManageSlotItem>[],
            fromStatus: ManageSlotStatus.available,
            toStatus: ManageSlotStatus.blocked,
            note: 'Blocked for local maintenance review',
          );
        }
        return seeded;
      case ManagedTurfStatus.inactive:
        if (manageSlotDateOptions.isNotEmpty) {
          final todayId = manageSlotDateOptions.first.id;
          seeded[todayId] = [
            for (final slot in seeded[todayId] ?? const <ManageSlotItem>[])
              slot.copyWith(
                status: ManageSlotStatus.blocked,
                note: 'Blocked while venue stays inactive',
              ),
          ];
        }
        return seeded;
    }
  }

  static List<ManageSlotItem> _applyFirstMatchingStatus(
    List<ManageSlotItem> slots, {
    required ManageSlotStatus fromStatus,
    required ManageSlotStatus toStatus,
    required String note,
  }) {
    var updated = false;

    return [
      for (final slot in slots)
        if (!updated && slot.status == fromStatus)
          (() {
            updated = true;
            return slot.copyWith(status: toStatus, note: note);
          })()
        else
          slot.copyWith(),
    ];
  }
}

class _OwnerTurfRuntime {
  const _OwnerTurfRuntime({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.basePricePerHour,
    required this.status,
    required this.imageUrl,
    required this.accentColor,
    required this.slotsByDate,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final double basePricePerHour;
  final ManagedTurfStatus status;
  final String imageUrl;
  final Color accentColor;
  final Map<String, List<ManageSlotItem>> slotsByDate;
}

class _SlotCounts {
  const _SlotCounts({
    this.available = 0,
    this.booked = 0,
    this.blocked = 0,
    this.peak = 0,
  });

  factory _SlotCounts.fromSlots(List<ManageSlotItem> slots) {
    var available = 0;
    var booked = 0;
    var blocked = 0;
    var peak = 0;

    for (final slot in slots) {
      switch (slot.status) {
        case ManageSlotStatus.available:
          available += 1;
          break;
        case ManageSlotStatus.booked:
          booked += 1;
          break;
        case ManageSlotStatus.blocked:
          blocked += 1;
          break;
        case ManageSlotStatus.peak:
          peak += 1;
          break;
      }
    }

    return _SlotCounts(
      available: available,
      booked: booked,
      blocked: blocked,
      peak: peak,
    );
  }

  final int available;
  final int booked;
  final int blocked;
  final int peak;

  int get total => available + booked + blocked + peak;
}
