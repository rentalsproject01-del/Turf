import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../favorites/presentation/models/favorite_turf_item.dart';
import '../../../favorites/presentation/state/local_favorites_store.dart';
import '../../../slot_selection/presentation/models/slot_selection_models.dart';
import '../data/turf_details_mock_data.dart';
import '../models/turf_detail.dart';

class TurfDetailsPage extends StatefulWidget {
  const TurfDetailsPage({super.key, required this.turfId});

  final String turfId;

  @override
  State<TurfDetailsPage> createState() => _TurfDetailsPageState();
}

class _TurfDetailsPageState extends State<TurfDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final detail = turfDetailsMockData[widget.turfId];
    if (detail == null) {
      return _TurfDetailsNotFound(onBack: () => context.pop());
    }

    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: favoritesStore,
      builder: (context, _) {
        final isFavorite = favoritesStore.isFavorite(detail.id);

        return Scaffold(
          backgroundColor: AppColors.backgroundDark,
          bottomNavigationBar: SafeArea(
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
              child: ElevatedButton(
                onPressed: () => _openSlotSelection(context, detail),
                child: const Text('Book Now'),
              ),
            ),
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _HeroSection(
                  detail: detail,
                  isFavorite: isFavorite,
                  onBack: () => context.pop(),
                  onFavoriteTap: () => _toggleFavorite(detail),
                ),
              ),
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
                      Text(
                        detail.name,
                        style: textTheme.displaySmall?.copyWith(
                          color: AppColors.textOnDark,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          const Icon(
                            Icons.place_outlined,
                            color: AppColors.textMutedOnDark,
                            size: 18,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Text(
                              detail.location,
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMutedOnDark,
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
                            label: detail.category,
                            icon: Icons.sports_soccer_rounded,
                          ),
                          _InfoPill(
                            label:
                                '${detail.rating.toStringAsFixed(1)} (${detail.reviewCount} reviews)',
                            icon: Icons.star_rounded,
                            accent: AppColors.accent,
                          ),
                          _InfoPill(
                            label: detail.distance,
                            icon: Icons.near_me_outlined,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _PriceSummary(detail: detail),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoSection(
                        title: 'About',
                        child: Text(
                          detail.description,
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.textMutedOnDark,
                            height: 1.65,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoSection(
                        title: 'Facilities',
                        child: GridView.builder(
                          itemCount: detail.amenities.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: AppSpacing.md,
                                mainAxisSpacing: AppSpacing.md,
                                childAspectRatio: 2.3,
                              ),
                          itemBuilder: (context, index) {
                            final amenity = detail.amenities[index];
                            return _AmenityCard(amenity: amenity);
                          },
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoSection(
                        title: 'Highlights',
                        child: Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: detail.highlights
                              .map(
                                (highlight) => _HighlightChip(label: highlight),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoSection(
                        title: 'Open Hours',
                        child: Row(
                          children: [
                            const Icon(
                              Icons.schedule_rounded,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                detail.openHours,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoSection(
                        title: 'Today\'s Availability',
                        child: Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: detail.availableSlots
                              .map((slot) => _SlotChip(slot: slot))
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoSection(
                        title: 'Reviews',
                        child: Column(
                          children: detail.reviews
                              .map(
                                (review) => Padding(
                                  padding: EdgeInsets.only(
                                    bottom: review == detail.reviews.last
                                        ? 0
                                        : AppSpacing.md,
                                  ),
                                  child: _ReviewCard(review: review),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openSlotSelection(BuildContext context, TurfDetail detail) {
    context.push(
      RouteNames.slotSelection,
      extra: SlotSelectionPageArgs(
        turfId: detail.id,
        turfName: detail.name,
        location: detail.location,
        category: detail.category,
        imageUrl: detail.imageUrl,
        pricePerHour: detail.pricePerHour.toInt(),
        peakPricePerHour: detail.peakPricePerHour.toInt(),
        accentColor: detail.accentColor,
      ),
    );
  }

  void _toggleFavorite(TurfDetail detail) {
    final isNowFavorite = favoritesStore.toggleFavorite(
      _favoriteItemFromDetail(detail),
    );

    final message = isNowFavorite
        ? '${detail.name} added to favorites.'
        : '${detail.name} removed from favorites.';

    showAppMessage(context, message);
  }

  FavoriteTurfItem _favoriteItemFromDetail(TurfDetail detail) {
    return FavoriteTurfItem(
      id: detail.id,
      name: detail.name,
      location: detail.location,
      category: detail.category,
      rating: detail.rating,
      pricePerHour: detail.pricePerHour,
      distance: detail.distance,
      imageUrl: detail.imageUrl,
      accentColor: detail.accentColor,
      available: detail.available,
      savedLabel: 'Saved from turf details',
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.detail,
    required this.isFavorite,
    required this.onBack,
    required this.onFavoriteTap,
  });

  final TurfDetail detail;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            detail.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    detail.accentColor.withValues(alpha: 0.5),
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
                  Colors.black.withValues(alpha: 0.22),
                  Colors.black.withValues(alpha: 0.62),
                ],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  Row(
                    children: [
                      _HeroButton(
                        icon: Icons.arrow_back_rounded,
                        onTap: onBack,
                      ),
                      const Spacer(),
                      _HeroButton(
                        icon: isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        onTap: onFavoriteTap,
                        iconColor: isFavorite
                            ? AppColors.accent
                            : AppColors.textOnDark,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          detail.available ? 'Available today' : 'High demand',
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge?.copyWith(color: Colors.white),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: detail.available
                              ? AppColors.primary.withValues(alpha: 0.92)
                              : Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                        ),
                        child: Text(
                          detail.available ? 'Open' : 'Few slots left',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.textOnDark,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Ink(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.36),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.label,
    required this.icon,
    this.accent = AppColors.primary,
  });

  final String label;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: accent),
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

class _PriceSummary extends StatelessWidget {
  const _PriceSummary({required this.detail});

  final TurfDetail detail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            detail.accentColor.withValues(alpha: 0.22),
            AppColors.surfaceDarkAlt,
          ],
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Price per hour',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '₹${detail.pricePerHour.toStringAsFixed(0)}',
                  style: textTheme.displaySmall?.copyWith(
                    color: AppColors.textOnDark,
                    fontSize: 28,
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
                'Peak hours',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMutedOnDark,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '₹${detail.peakPricePerHour.toStringAsFixed(0)}/hour',
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.child});

  final String title;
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
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}

class _AmenityCard extends StatelessWidget {
  const _AmenityCard({required this.amenity});

  final TurfAmenity amenity;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Icon(amenity.icon, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              amenity.label,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textOnDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HighlightChip extends StatelessWidget {
  const _HighlightChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: AppColors.textOnDark),
      ),
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({required this.slot});

  final TurfSlot slot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: slot.available
            ? AppColors.primary.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: slot.available
              ? AppColors.primary.withValues(alpha: 0.6)
              : Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Text(
        slot.time,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: slot.available
              ? AppColors.textOnDark
              : AppColors.textMutedOnDark,
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});

  final TurfReview review;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  review.name,
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Row(
                children: List<Widget>.generate(
                  5,
                  (index) => Icon(
                    Icons.star_rounded,
                    size: 16,
                    color: index < review.rating
                        ? AppColors.accent
                        : Colors.white.withValues(alpha: 0.14),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            review.comment,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textMutedOnDark,
              height: 1.6,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            review.dateLabel,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textMutedOnDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _TurfDetailsNotFound extends StatelessWidget {
  const _TurfDetailsNotFound({required this.onBack});

  final VoidCallback onBack;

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
                onPressed: onBack,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.06),
                  foregroundColor: AppColors.textOnDark,
                ),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const Spacer(),
              Text(
                'Turf not found',
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textOnDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'This turf detail is not available in the current local mock data.',
                style: textTheme.bodyLarge?.copyWith(
                  color: AppColors.textMutedOnDark,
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
