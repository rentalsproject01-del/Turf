import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/session/local_session_store.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../data/owner_profile_mock_data.dart';
import '../models/owner_profile_models.dart';
import '../widgets/owner_profile_widgets.dart';

class OwnerProfilePage extends StatelessWidget {
  const OwnerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: sessionStore,
      builder: (context, _) {
        final profile = _sessionBackedOwnerProfile();

        return Scaffold(
          backgroundColor: AppColors.backgroundDark,
          body: Stack(
            children: [
              const Positioned(
                top: -120,
                right: -70,
                child: AmbientOrb(diameter: 270, color: AppColors.primary),
              ),
              const Positioned(
                top: 260,
                left: -110,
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
                          AppSpacing.md,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () =>
                                      context.go(RouteNames.ownerDashboard),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white.withValues(
                                      alpha: 0.06,
                                    ),
                                    foregroundColor: AppColors.textOnDark,
                                  ),
                                  icon: const Icon(Icons.arrow_back_rounded),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    'Owner Profile',
                                    style: textTheme.headlineSmall?.copyWith(
                                      color: AppColors.textOnDark,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.sm,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.06),
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.xl,
                                    ),
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.08,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Runtime session',
                                    style: textTheme.labelLarge?.copyWith(
                                      color: AppColors.textOnDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Manage your business account, settings, and owner tools.',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Everything related to venue operations, support, and owner account actions in one place.',
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMutedOnDark,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            OwnerProfileSummaryCard(profile: profile),
                            const SizedBox(height: AppSpacing.xl),
                            const OwnerProfileSectionHeader(
                              title: 'Operations',
                              subtitle:
                                  'Core owner actions for managing business, venues, bookings, and revenue',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverList.separated(
                        itemCount: ownerOperationsOptions.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final option = ownerOperationsOptions[index];
                          return OwnerProfileOptionTile(
                            option: option,
                            onTap: () => _handleOptionTap(context, option),
                          );
                        },
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.xl,
                          AppSpacing.lg,
                          AppSpacing.md,
                        ),
                        child: const OwnerProfileSectionHeader(
                          title: 'Support & Access',
                          subtitle:
                              'Alerts, help resources, legal info, and role-level account actions',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverList.separated(
                        itemCount: ownerSupportOptions.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final option = ownerSupportOptions[index];
                          return OwnerProfileOptionTile(
                            option: option,
                            onTap: () => _handleOptionTap(context, option),
                          );
                        },
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.xl,
                          AppSpacing.lg,
                          AppSpacing.md,
                        ),
                        child: const OwnerProfileSectionHeader(
                          title: 'Session',
                          subtitle:
                              'App state and sign-out controls for the current owner preview',
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverList.separated(
                        itemCount: ownerSessionOptions.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final option = ownerSessionOptions[index];
                          return OwnerProfileOptionTile(
                            option: option,
                            onTap: () => _handleOptionTap(context, option),
                          );
                        },
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.xl,
                          AppSpacing.lg,
                          AppSpacing.lg,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(
                              AppRadius.xl + 4,
                            ),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.08),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'App Info',
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                'Turf Booking App',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                'Owner UI Preview · Version 0.1.0',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textMutedOnDark,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                'This screen now reads runtime session identity locally, while live business settings, payouts, and notifications remain future work.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textMutedOnDark,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleOptionTap(BuildContext context, OwnerProfileOptionItem option) {
    switch (option.action) {
      case OwnerProfileAction.editBusinessProfile:
        _showPlaceholder(
          context,
          'Business profile editing will be added in a later phase.',
        );
        return;
      case OwnerProfileAction.myTurf:
        context.go(RouteNames.myTurf);
        return;
      case OwnerProfileAction.manageSlots:
        _showPlaceholder(
          context,
          'Manage Slots needs a selected turf in the current flow.',
        );
        return;
      case OwnerProfileAction.ownerBookings:
        context.go(RouteNames.ownerBookings);
        return;
      case OwnerProfileAction.earnings:
        context.go(RouteNames.earnings);
        return;
      case OwnerProfileAction.payoutSettings:
        _showPlaceholder(
          context,
          'Payout settings will be added in a later phase.',
        );
        return;
      case OwnerProfileAction.notifications:
        _showPlaceholder(
          context,
          'Owner notifications remain UI-only in this phase.',
        );
        return;
      case OwnerProfileAction.helpSupport:
        _showPlaceholder(
          context,
          'Help and support tools will be added in a later phase.',
        );
        return;
      case OwnerProfileAction.termsPrivacy:
        _showPlaceholder(
          context,
          'Terms and privacy pages will be added in a later phase.',
        );
        return;
      case OwnerProfileAction.switchRole:
        sessionStore.setActiveRole(UserRole.user);
        context.go(RouteNames.userHome);
        return;
      case OwnerProfileAction.logout:
        _showLogoutSheet(context);
        return;
    }
  }

  void _showPlaceholder(BuildContext context, String message) {
    showPlaceholderMessage(context, message);
  }

  void _showLogoutSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        final textTheme = Theme.of(sheetContext).textTheme;

        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    color: AppColors.danger,
                    size: 30,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Logout from the owner session?',
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'This clears the runtime local session and returns you to login.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.textMutedOnDark,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(sheetContext).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textOnDark,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),
                        ),
                        child: const Text('Stay Here'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          sessionStore.clearSession();
                          context.go(RouteNames.login);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.danger,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),
                        ),
                        child: const Text('Logout'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  OwnerProfileData _sessionBackedOwnerProfile() {
    final sessionName = sessionStore.displayName.trim();
    final sessionEmail = sessionStore.email.trim();

    return OwnerProfileData(
      ownerName: sessionName.isEmpty ? mockOwnerProfile.ownerName : sessionName,
      businessName: mockOwnerProfile.businessName,
      email: sessionEmail.isEmpty ? mockOwnerProfile.email : sessionEmail,
      phone: mockOwnerProfile.phone,
      cityLabel: mockOwnerProfile.cityLabel,
      businessLabel: mockOwnerProfile.businessLabel,
      joinedLabel: mockOwnerProfile.joinedLabel,
      avatarLabel: sessionStore.initials,
      stats: mockOwnerProfile.stats,
    );
  }
}
