import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/session/local_session_store.dart';
import '../../../../shared/widgets/ambient_orb.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/secondary_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _hasInteracted = false;

  bool get _canSubmit =>
      _nameController.text.trim().isNotEmpty &&
      _emailController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty &&
      _confirmPasswordController.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_handleFieldChange);
    _emailController.addListener(_handleFieldChange);
    _passwordController.addListener(_handleFieldChange);
    _confirmPasswordController.addListener(_handleFieldChange);
  }

  @override
  void dispose() {
    _nameController
      ..removeListener(_handleFieldChange)
      ..dispose();
    _emailController
      ..removeListener(_handleFieldChange)
      ..dispose();
    _passwordController
      ..removeListener(_handleFieldChange)
      ..dispose();
    _confirmPasswordController
      ..removeListener(_handleFieldChange)
      ..dispose();
    super.dispose();
  }

  void _handleFieldChange() {
    setState(() {});
  }

  String? _validateName(String? value) {
    if ((value?.trim() ?? '').isEmpty) {
      return 'Enter your full name';
    }

    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Enter your email address';
    }

    const emailPattern = r'^[^\s@]+@[^\s@]+\.[^\s@]+$';
    if (!RegExp(emailPattern).hasMatch(email)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if ((value ?? '').isEmpty) {
      return 'Create a password';
    }

    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if ((value ?? '').isEmpty) {
      return 'Confirm your password';
    }

    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    setState(() {
      _hasInteracted = true;
    });

    if (_formKey.currentState?.validate() ?? false) {
      sessionStore.startMockSession(
        displayName: _nameController.text.trim(),
        email: _emailController.text.trim(),
      );
      context.go(RouteNames.roleSelection);
    }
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
                left: -70,
                child: AmbientOrb(diameter: 260, color: AppColors.primary),
              ),
              const Positioned(
                bottom: -120,
                right: -50,
                child: AmbientOrb(diameter: 220, color: AppColors.accent),
              ),
              GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight:
                              constraints.maxHeight - (AppSpacing.lg * 2),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () => context.go(RouteNames.login),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white.withValues(
                                      alpha: 0.06,
                                    ),
                                    foregroundColor: AppColors.textOnDark,
                                  ),
                                  icon: const Icon(Icons.arrow_back_rounded),
                                ),
                                const Spacer(),
                                TextButton(
                                  onPressed: () => context.go(RouteNames.login),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.primary,
                                  ),
                                  child: const Text('Log In'),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xl),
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
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Text(
                                'Create Account',
                                style: textTheme.labelLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Set up your TurfBook account in a minute.',
                              style: textTheme.displaySmall?.copyWith(
                                color: AppColors.textOnDark,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.6,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'Start with a few basic details. Everything here stays local in this phase.',
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMutedOnDark,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl + 4),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(
                                  AppRadius.xl + 4,
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.18),
                                    blurRadius: 24,
                                    offset: const Offset(0, 16),
                                  ),
                                ],
                              ),
                              child: Form(
                                key: _formKey,
                                autovalidateMode: _hasInteracted
                                    ? AutovalidateMode.onUserInteraction
                                    : AutovalidateMode.disabled,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Your details',
                                      style: textTheme.titleLarge?.copyWith(
                                        color: AppColors.textOnDark,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      'Create your account to continue into role selection.',
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: AppColors.textMutedOnDark,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.lg),
                                    AppTextField(
                                      controller: _nameController,
                                      label: 'Full name',
                                      hintText: 'Enter your full name',
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [AutofillHints.name],
                                      prefixIcon: Icon(
                                        Icons.badge_outlined,
                                        color: AppColors.textMutedOnDark,
                                      ),
                                      validator: _validateName,
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    AppTextField(
                                      controller: _emailController,
                                      label: 'Email',
                                      hintText: 'Enter your email address',
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [
                                        AutofillHints.email,
                                      ],
                                      prefixIcon: Icon(
                                        Icons.mail_outline_rounded,
                                        color: AppColors.textMutedOnDark,
                                      ),
                                      validator: _validateEmail,
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    AppTextField(
                                      controller: _passwordController,
                                      label: 'Password',
                                      hintText: 'Create a password',
                                      obscureText: !_showPassword,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [
                                        AutofillHints.newPassword,
                                      ],
                                      prefixIcon: Icon(
                                        Icons.lock_outline_rounded,
                                        color: AppColors.textMutedOnDark,
                                      ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _showPassword = !_showPassword;
                                          });
                                        },
                                        color: AppColors.textMutedOnDark,
                                        icon: Icon(
                                          _showPassword
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                        ),
                                      ),
                                      validator: _validatePassword,
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    AppTextField(
                                      controller: _confirmPasswordController,
                                      label: 'Confirm password',
                                      hintText: 'Re-enter your password',
                                      obscureText: !_showConfirmPassword,
                                      textInputAction: TextInputAction.done,
                                      autofillHints: const [
                                        AutofillHints.newPassword,
                                      ],
                                      prefixIcon: Icon(
                                        Icons.lock_person_outlined,
                                        color: AppColors.textMutedOnDark,
                                      ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _showConfirmPassword =
                                                !_showConfirmPassword;
                                          });
                                        },
                                        color: AppColors.textMutedOnDark,
                                        icon: Icon(
                                          _showConfirmPassword
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                        ),
                                      ),
                                      validator: _validateConfirmPassword,
                                      onFieldSubmitted: (_) => _submit(),
                                    ),
                                    const SizedBox(height: AppSpacing.lg),
                                    PrimaryButton(
                                      label: 'Create Account',
                                      onPressed: _canSubmit ? _submit : null,
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    SecondaryButton(
                                      label: 'Back to Login',
                                      onPressed: () =>
                                          context.go(RouteNames.login),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Center(
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                runSpacing: 2,
                                children: [
                                  Text(
                                    'Already have an account?',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: AppColors.textMutedOnDark,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        context.go(RouteNames.login),
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.primary,
                                      padding: EdgeInsets.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: const Text('Log in'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
