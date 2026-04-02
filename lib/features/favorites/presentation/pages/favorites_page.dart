import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/user_tab_scaffold.dart';
import '../data/favorites_mock_data.dart';
import '../models/favorite_turf_item.dart';
import '../state/local_favorites_store.dart';
import '../widgets/favorite_turf_card.dart';
import '../widgets/favorites_empty_state.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  String _selectedFilter = favoriteTurfFilters.first;

  List<FavoriteTurfItem> get _visibleFavorites {
    final favorites = favoritesStore.items;
    if (_selectedFilter == 'All') {
      return favorites;
    }
    if (_selectedFilter == 'Available') {
      return favorites.where((item) => item.available).toList();
    }
    return favorites.where((item) => item.category == _selectedFilter).toList();
  }

  @override
  void initState() {
    super.initState();
    favoritesStore.addListener(_handleFavoritesChanged);
  }

  @override
  void dispose() {
    favoritesStore.removeListener(_handleFavoritesChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: favoritesStore,
      builder: (context, _) {
        final favorites = favoritesStore.items;
        final visibleFavorites = _visibleFavorites;

        return UserTabScaffold(
          currentTab: UserShellTab.favorites,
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
                              'Favorites',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          _TopLabel(
                            icon: Icons.bookmark_added_rounded,
                            label: '${favorites.length} saved',
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Saved venues',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMutedOnDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SizedBox(
                        height: 42,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: favoriteTurfFilters.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: AppSpacing.sm),
                          itemBuilder: (context, index) {
                            final filter = favoriteTurfFilters[index];
                            return _FilterChip(
                              label: filter,
                              isSelected: filter == _selectedFilter,
                              onTap: () {
                                setState(() {
                                  _selectedFilter = filter;
                                });
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        favorites.isEmpty
                            ? 'No saved venues'
                            : '${visibleFavorites.length} venues',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMutedOnDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (favorites.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.md,
                      AppSpacing.lg,
                      AppSpacing.xl,
                    ),
                    child: FavoritesEmptyState(
                      onBrowseTap: () => context.go(RouteNames.turfListing),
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
                    itemCount: visibleFavorites.length,
                    itemBuilder: (context, index) {
                      final item = visibleFavorites[index];
                      return FavoriteTurfCard(
                        item: item,
                        onTap: () => context.push(RouteNames.turfDetailsPath(item.id)),
                        onRemove: () => _removeFavorite(item),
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

  void _removeFavorite(FavoriteTurfItem item) {
    final removedIndex = favoritesStore.indexOfId(item.id);
    if (removedIndex == -1) {
      return;
    }

    favoritesStore.removeFavoriteById(item.id);

    showAppMessage(
      context,
      '${item.name} removed from favorites.',
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => favoritesStore.addFavorite(item, atIndex: removedIndex),
      ),
    );
  }

  void _handleFavoritesChanged() {
    final shouldResetFilter =
        _selectedFilter != favoriteTurfFilters.first &&
        !favoritesStore.items.any(
          (favorite) => _matchesFilter(favorite, _selectedFilter),
        );

    if (!mounted || !shouldResetFilter) {
      return;
    }

    setState(() {
      _selectedFilter = favoriteTurfFilters.first;
    });
  }

  bool _matchesFilter(FavoriteTurfItem item, String filter) {
    if (filter == 'All') {
      return true;
    }
    if (filter == 'Available') {
      return item.available;
    }
    return item.category == filter;
  }
}

class _TopLabel extends StatelessWidget {
  const _TopLabel({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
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
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: textTheme.labelLarge?.copyWith(color: AppColors.textOnDark),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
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
