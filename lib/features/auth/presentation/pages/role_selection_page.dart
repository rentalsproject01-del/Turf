import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/session/local_session_store.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/secondary_button.dart';

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage> {
  UserRole? _selectedRole;

  @override
  void initState() {
    super.initState();
    _selectedRole = sessionStore.activeRole;
  }

  void _handleContinue() {
    final selectedRole = _selectedRole;
    if (selectedRole == null) {
      return;
    }

    sessionStore.setActiveRole(selectedRole);

    switch (selectedRole) {
      case UserRole.user:
        context.go(RouteNames.userHome);
      case UserRole.owner:
        context.go(RouteNames.ownerDashboard);
    }
  }

  void _goBackToLogin() {
    sessionStore.clearSession();
    context.go(RouteNames.login);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.backgroundDark,
              Color(0xFF101814),
              AppColors.backgroundDark,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: -120,
                right: -60,
                child: AmbientOrb(diameter: 260, color: AppColors.primary),
              ),
              const Positioned(
                bottom: -120,
                left: -60,
                child: AmbientOrb(diameter: 220, color: AppColors.accent),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: _goBackToLogin,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white.withValues(
                              alpha: 0.06,
                            ),
                            foregroundColor: AppColors.textOnDark,
                          ),
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(AppRadius.xl),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.08),
                            ),
                          ),
                          child: Text(
                            'One last step',
                            style: textTheme.labelLarge?.copyWith(
                              color: AppColors.textOnDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      'Choose how you want to use TurfBook.',
                      style: textTheme.displaySmall?.copyWith(
                        color: AppColors.textOnDark,
                        fontSize: 31,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Select the experience that fits you best right now. You can continue into the user flow or the owner flow from here.',
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.textMutedOnDark,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl + 4),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            _RoleOptionCard(
                              role: UserRole.user,
                              title: 'User',
                              description:
                                  'Discover nearby turfs, book slots, and manage your upcoming games with a player-first experience.',
                              icon: Icons.person_rounded,
                              badge: 'Book and play',
                              highlights: const [
                                'Browse turfs',
                                'Reserve slots',
                                'Track bookings',
                              ],
                              isSelected: _selectedRole == UserRole.user,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.user;
                                });
                              },
                            ),
                            const SizedBox(height: AppSpacing.md),
                            _RoleOptionCard(
                              role: UserRole.owner,
                              title: 'Owner',
                              description:
                                  'Manage your venue, review bookings, and stay on top of slots and business operations.',
                              icon: Icons.storefront_rounded,
                              badge: 'Run your turf',
                              highlights: const [
                                'Manage slots',
                                'Handle bookings',
                                'View performance',
                              ],
                              isSelected: _selectedRole == UserRole.owner,
                              onTap: () {
                                setState(() {
                                  _selectedRole = UserRole.owner;
                                });
                              },
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(AppSpacing.md),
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
                                _selectedRole == null
                                    ? 'Select a role to continue.'
                                    : _selectedRole == UserRole.user
                                    ? 'You are heading into the user experience.'
                                    : 'You are heading into the owner experience.',
                                textAlign: TextAlign.center,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textMutedOnDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    PrimaryButton(
                      label: 'Continue',
                      onPressed: _selectedRole == null ? null : _handleContinue,
                      icon: const Icon(Icons.arrow_forward_rounded),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SecondaryButton(
                      label: 'Back to Login',
                      onPressed: _goBackToLogin,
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

class _RoleOptionCard extends StatelessWidget {
  const _RoleOptionCard({
    required this.role,
    required this.title,
    required this.description,
    required this.icon,
    required this.badge,
    required this.highlights,
    required this.isSelected,
    required this.onTap,
  });

  final UserRole role;
  final String title;
  final String description;
  final IconData icon;
  final String badge;
  final List<String> highlights;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accentColor = role == UserRole.user
        ? AppColors.primary
        : AppColors.accent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: isSelected
            ? accentColor.withValues(alpha: 0.14)
            : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.xl + 4),
        border: Border.all(
          color: isSelected
              ? accentColor.withValues(alpha: 0.92)
              : Colors.white.withValues(alpha: 0.08),
          width: isSelected ? 1.6 : 1,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: accentColor.withValues(alpha: 0.18),
                  blurRadius: 24,
                  offset: const Offset(0, 14),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.xl + 4),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: Icon(icon, color: accentColor, size: 28),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.06),
                              borderRadius: BorderRadius.circular(AppRadius.xl),
                            ),
                            child: Text(
                              badge,
                              style: textTheme.labelLarge?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            title,
                            style: textTheme.titleLarge?.copyWith(
                              color: AppColors.textOnDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? accentColor : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? accentColor
                              : Colors.white.withValues(alpha: 0.2),
                          width: 1.6,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.black,
                              size: 18,
                            )
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  description,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMutedOnDark,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: highlights.map((highlight) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Text(
                        highlight,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textOnDark,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
