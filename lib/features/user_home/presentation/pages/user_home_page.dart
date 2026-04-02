import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/user_tab_scaffold.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  int _selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    final selectedCategory = _categories[_selectedCategoryIndex];
    final filteredTurfs = _allTurfs
        .where((turf) => turf.category == selectedCategory.label)
        .toList();
    final popularTurfs = filteredTurfs.isEmpty ? _allTurfs : filteredTurfs;

    return UserTabScaffold(
      currentTab: UserShellTab.home,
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
                  _HomeHeader(
                    onNotificationsTap: () => _showPlaceholder(
                      context,
                      'Notifications are not available in this phase yet.',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _SearchBar(onTap: () => context.go(RouteNames.turfListing)),
                  const SizedBox(height: AppSpacing.lg),
                  _OfferBanner(onTap: () => context.go(RouteNames.turfListing)),
                  const SizedBox(height: AppSpacing.xl),
                  const _SectionHeader(title: 'Sports'),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    height: 108,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        return _CategoryCard(
                          category: category,
                          isSelected: index == _selectedCategoryIndex,
                          onTap: () => setState(
                            () => _selectedCategoryIndex = index,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _SectionHeader(
                    title: 'Popular turf',
                    actionLabel: 'See all',
                    onActionTap: () => context.go(RouteNames.turfListing),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            sliver: SliverList.separated(
              itemCount: popularTurfs.length,
              itemBuilder: (context, index) {
                final turf = popularTurfs[index];
                return _TurfCard(
                  turf: turf,
                  onTap: () => context.push(RouteNames.turfDetailsPath(turf.id)),
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            ),
          ),
        ],
      ),
    );
  }

  void _showPlaceholder(BuildContext context, String message) {
    showPlaceholderMessage(context, message);
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.onNotificationsTap});

  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark,
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.place_rounded,
                      color: AppColors.primary,
                      size: 18,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      'Bangalore, Karnataka',
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.textOnDark,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Find your turf',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        IconButton(
          onPressed: onNotificationsTap,
          style: IconButton.styleFrom(
            backgroundColor: AppColors.surfaceDark,
            foregroundColor: AppColors.textOnDark,
            fixedSize: const Size(52, 52),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
          ),
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap});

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
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(AppRadius.xl + 4),
            border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.search_rounded,
                color: AppColors.textMutedOnDark,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  'Search turf or location',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
                  ),
                ),
              ),
              const Icon(Icons.tune_rounded, color: AppColors.textMutedOnDark),
            ],
          ),
        ),
      ),
    );
  }
}

class _OfferBanner extends StatelessWidget {
  const _OfferBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceDarkAlt,
        borderRadius: BorderRadius.circular(AppRadius.xl + 6),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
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
                    color: AppColors.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                  child: Text(
                    'FIRST BOOKING',
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  '20% off on your first booking',
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Valid on selected venues.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          FilledButton(
            onPressed: onTap,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            child: const Text('Book now'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textOnDark,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onActionTap,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final _SportCategory category;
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
          width: 96,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: isSelected
                ? category.accentColor.withValues(alpha: 0.14)
                : AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: isSelected
                  ? category.accentColor.withValues(alpha: 0.9)
                  : Colors.white.withValues(alpha: 0.06),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(category.icon, color: category.accentColor, size: 28),
              const SizedBox(height: AppSpacing.sm),
              Text(
                category.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TurfCard extends StatelessWidget {
  const _TurfCard({required this.turf, required this.onTap});

  final _TurfPreview turf;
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
                  height: 176,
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
                                turf.accentColor.withValues(alpha: 0.5),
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
                              Colors.black.withValues(alpha: 0.05),
                              Colors.black.withValues(alpha: 0.58),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: AppSpacing.md,
                        left: AppSpacing.md,
                        child: _PillLabel(label: turf.category),
                      ),
                      Positioned(
                        top: AppSpacing.md,
                        right: AppSpacing.md,
                        child: _PillLabel(
                          label: turf.rating.toStringAsFixed(1),
                          icon: Icons.star_rounded,
                          accent: AppColors.accent,
                        ),
                      ),
                      Positioned(
                        right: AppSpacing.md,
                        bottom: AppSpacing.md,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: turf.available
                                ? AppColors.primary.withValues(alpha: 0.92)
                                : Colors.black.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(AppRadius.xl),
                          ),
                          child: Text(
                            turf.available ? 'Available' : 'Booked',
                            style: textTheme.labelLarge?.copyWith(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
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
                      turf.name,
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
                            turf.location,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textMutedOnDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Text(
                          '\u20B9${turf.pricePerHour.toStringAsFixed(0)}',
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '/hour',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMutedOnDark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          turf.distance,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMutedOnDark,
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

class _PillLabel extends StatelessWidget {
  const _PillLabel({
    required this.label,
    this.icon,
    this.accent = Colors.white,
  });

  final String label;
  final IconData? icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: accent),
            const SizedBox(width: 4),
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

class _SportCategory {
  const _SportCategory({
    required this.label,
    required this.icon,
    required this.accentColor,
  });

  final String label;
  final IconData icon;
  final Color accentColor;
}

class _TurfPreview {
  const _TurfPreview({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.pricePerHour,
    required this.distance,
    required this.category,
    required this.available,
    required this.imageUrl,
    required this.accentColor,
  });

  final String id;
  final String name;
  final String location;
  final double rating;
  final double pricePerHour;
  final String distance;
  final String category;
  final bool available;
  final String imageUrl;
  final Color accentColor;
}

const _categories = <_SportCategory>[
  _SportCategory(
    label: 'Football',
    icon: Icons.sports_soccer_rounded,
    accentColor: AppColors.primary,
  ),
  _SportCategory(
    label: 'Cricket',
    icon: Icons.sports_cricket_rounded,
    accentColor: AppColors.accent,
  ),
  _SportCategory(
    label: 'Badminton',
    icon: Icons.sports_tennis_rounded,
    accentColor: Color(0xFF38BDF8),
  ),
  _SportCategory(
    label: 'Box Cricket',
    icon: Icons.grid_view_rounded,
    accentColor: Color(0xFFFB7185),
  ),
];

const _allTurfs = <_TurfPreview>[
  _TurfPreview(
    id: '1',
    name: 'Green Valley Sports Arena',
    location: 'Koramangala, Bangalore',
    rating: 4.8,
    pricePerHour: 1200,
    distance: '2.1 km',
    category: 'Football',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1759210720456-c9814f721479?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
  ),
  _TurfPreview(
    id: '2',
    name: 'Victory Sports Complex',
    location: 'Indiranagar, Bangalore',
    rating: 4.6,
    pricePerHour: 1000,
    distance: '3.4 km',
    category: 'Football',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1612607696387-f139f76bdd6c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
  ),
  _TurfPreview(
    id: '3',
    name: 'Champions Cricket Academy',
    location: 'Whitefield, Bangalore',
    rating: 4.7,
    pricePerHour: 1500,
    distance: '5.0 km',
    category: 'Cricket',
    available: false,
    imageUrl:
        'https://images.unsplash.com/photo-1774600551660-1065d43c1587?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.accent,
  ),
  _TurfPreview(
    id: '4',
    name: 'Elite Badminton Center',
    location: 'HSR Layout, Bangalore',
    rating: 4.9,
    pricePerHour: 800,
    distance: '1.6 km',
    category: 'Badminton',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1624024834874-2a1611305604?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF38BDF8),
  ),
  _TurfPreview(
    id: '5',
    name: 'Premier Sports Hub',
    location: 'Marathahalli, Bangalore',
    rating: 4.5,
    pricePerHour: 1100,
    distance: '4.8 km',
    category: 'Football',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1758635957744-6ad5f3e2f7fb?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
  ),
];
