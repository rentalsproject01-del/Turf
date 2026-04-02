import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/session/local_session_store.dart';
import '../../../../shared/utils/app_feedback.dart';
import '../../../../shared/widgets/user_tab_scaffold.dart';
import '../data/profile_mock_data.dart';
import '../models/profile_models.dart';
import '../widgets/profile_option_tile.dart';
import '../widgets/profile_summary_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: sessionStore,
      builder: (context, _) {
        final profile = _sessionBackedProfile();
        final moreOptions = [...supportOptions, ...sessionOptions];

        return UserTabScaffold(
          currentTab: UserShellTab.profile,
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
                      Text(
                        'Profile',
                        style: textTheme.displaySmall?.copyWith(
                          color: AppColors.textOnDark,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Account and settings',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMutedOnDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ProfileSummaryCard(profile: profile),
                      const SizedBox(height: AppSpacing.xl),
                      const _SectionHeader(title: 'Account'),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                sliver: SliverList.separated(
                  itemCount: accountOptions.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final option = accountOptions[index];
                    return ProfileOptionTile(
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
                  child: const _SectionHeader(title: 'More'),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                sliver: SliverList.separated(
                  itemCount: moreOptions.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final option = moreOptions[index];
                    return ProfileOptionTile(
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
                    AppSpacing.xl,
                  ),
                  child: Text(
                    'Turf Booking App  •  v0.1.0',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textMutedOnDark,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleOptionTap(BuildContext context, ProfileOptionItem option) {
    switch (option.action) {
      case ProfileOptionAction.editProfile:
        _showPlaceholder(
          context,
          'Profile editing will be connected in a later phase.',
        );
        return;
      case ProfileOptionAction.myBookings:
        context.go(RouteNames.myBookings);
        return;
      case ProfileOptionAction.favorites:
        context.go(RouteNames.favorites);
        return;
      case ProfileOptionAction.notifications:
        _showPlaceholder(
          context,
          'Notification settings are not available in this phase yet.',
        );
        return;
      case ProfileOptionAction.paymentMethods:
        _showPlaceholder(
          context,
          'Payment methods will be added after backend support is ready.',
        );
        return;
      case ProfileOptionAction.helpSupport:
        _showPlaceholder(
          context,
          'Help and support actions are placeholders for now.',
        );
        return;
      case ProfileOptionAction.termsPrivacy:
        _showPlaceholder(
          context,
          'Terms and privacy pages will be added in a later phase.',
        );
        return;
      case ProfileOptionAction.switchRole:
        sessionStore.setActiveRole(UserRole.owner);
        context.go(RouteNames.ownerDashboard);
        return;
      case ProfileOptionAction.logout:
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
                  'Logout from this session?',
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'This clears the local session and returns you to login.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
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
                        child: const Text('Stay'),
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

  UserProfileData _sessionBackedProfile() {
    final sessionName = sessionStore.displayName.trim();
    final sessionEmail = sessionStore.email.trim();

    return UserProfileData(
      name: sessionName.isEmpty ? mockUserProfile.name : sessionName,
      email: sessionEmail.isEmpty ? mockUserProfile.email : sessionEmail,
      phone: mockUserProfile.phone,
      membershipLabel: mockUserProfile.membershipLabel,
      joinedLabel: mockUserProfile.joinedLabel,
      homeCity: mockUserProfile.homeCity,
      avatarLabel: sessionStore.initials,
      stats: mockUserProfile.stats,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        color: AppColors.textOnDark,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
