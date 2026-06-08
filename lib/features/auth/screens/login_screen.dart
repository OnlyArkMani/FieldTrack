import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final bool _isLoading = false;
  String _selectedRole = 'employee';

  final _roles = [
    {'key': 'employee', 'label': 'Employee', 'icon': Icons.person_rounded},
    {'key': 'supervisor', 'label': 'Supervisor', 'icon': Icons.supervisor_account_rounded},
    {'key': 'admin', 'label': 'Admin', 'icon': Icons.admin_panel_settings_rounded},
  ];

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();
    
    if (phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter phone and password')),
      );
      return;
    }

    final success = await ref.read(authProvider.notifier).login(phone, password);
    if (!mounted) return;

    if (success) {
      final role = ref.read(authProvider).userRole;
      switch (role) {
        case 'admin':
          context.go(AppRoutes.adminOverview);
          break;
        case 'supervisor':
          context.go(AppRoutes.supervisorDashboard);
          break;
        case 'employee':
        default:
          context.go(AppRoutes.employeeHome);
          break;
      }
    } else {
      final error = ref.read(authProvider).error ?? 'Login failed';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s6,
            vertical: AppSpacing.s8,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.s10),

              // Logo
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary600,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppColors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Text(
                    'FieldTrack',
                    style: AppTypography.headingLg(
                      color: isDark ? AppColors.gray50 : AppColors.gray900,
                    ),
                  ),
                ],
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: -0.2, end: 0),

              const SizedBox(height: AppSpacing.s10),

              Text(
                'Welcome back',
                style: AppTypography.display(
                  color: isDark ? AppColors.gray50 : AppColors.gray900,
                ),
              )
                  .animate(delay: 100.ms)
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: AppSpacing.s2),

              Text(
                'Sign in to your FieldTrack account',
                style: AppTypography.body(
                  color: isDark ? AppColors.gray400 : AppColors.gray600,
                ),
              )
                  .animate(delay: 150.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s8),

              // Role Selector
              Text(
                'SIGN IN AS',
                style: AppTypography.labelCaps(
                  color: isDark ? AppColors.gray400 : AppColors.gray500,
                ),
              )
                  .animate(delay: 200.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s3),

              Row(
                children: _roles.map((role) {
                  final isSelected = _selectedRole == role['key'];
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedRole = role['key'] as String),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.only(
                          right: role['key'] != 'admin' ? AppSpacing.s2 : 0,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.s3,
                          horizontal: AppSpacing.s2,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary600
                              : (isDark ? AppColors.darkSurface : AppColors.white),
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary600
                                : (isDark ? AppColors.darkBorder : AppColors.gray200),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              role['icon'] as IconData,
                              size: 20,
                              color: isSelected
                                  ? AppColors.white
                                  : (isDark ? AppColors.gray400 : AppColors.gray500),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              role['label'] as String,
                              style: AppTypography.caption(
                                color: isSelected
                                    ? AppColors.white
                                    : (isDark ? AppColors.gray400 : AppColors.gray600),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              )
                  .animate(delay: 250.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s6),

              // Phone field
              Text(
                'Phone Number',
                style: AppTypography.bodySm(
                  color: isDark ? AppColors.gray300 : AppColors.gray700,
                ).copyWith(fontWeight: FontWeight.w600),
              )
                  .animate(delay: 300.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s2),

              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                style: AppTypography.body(
                  color: isDark ? AppColors.gray50 : AppColors.gray900,
                ),
                decoration: InputDecoration(
                  hintText: '+91 9876543210',
                  prefixIcon: Icon(
                    Icons.phone_rounded,
                    size: 20,
                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                  ),
                ),
              )
                  .animate(delay: 350.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s3),

              // Password field
              Text(
                'Password',
                style: AppTypography.bodySm(
                  color: isDark ? AppColors.gray300 : AppColors.gray700,
                ).copyWith(fontWeight: FontWeight.w600),
              )
                  .animate(delay: 380.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s2),

              TextField(
                controller: _passwordController,
                obscureText: true,
                style: AppTypography.body(
                  color: isDark ? AppColors.gray50 : AppColors.gray900,
                ),
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: Icon(
                    Icons.lock_rounded,
                    size: 20,
                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                  ),
                  suffixIcon: Icon(
                    Icons.visibility_off_rounded,
                    size: 20,
                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                  ),
                ),
              )
                  .animate(delay: 400.ms)
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: AppSpacing.s2),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot password?',
                    style: AppTypography.bodySm(color: AppColors.primary600),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.s6),

              // Sign In Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: ref.watch(authProvider).isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                  ),
                  child: ref.watch(authProvider).isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(AppColors.white),
                          ),
                        )
                      : Text(
                          'Sign In',
                          style: AppTypography.heading(color: AppColors.white),
                        ),
                ),
              )
                  .animate(delay: 450.ms)
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: AppSpacing.s6),

              // Biometric hint
              Center(
                child: Column(
                  children: [
                    Text(
                      'or continue with',
                      style: AppTypography.body(
                        color: isDark ? AppColors.gray500 : AppColors.gray400,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s3),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.fingerprint_rounded, size: 20),
                      label: const Text('Biometric Login'),
                    ),
                  ],
                ),
              )
                  .animate(delay: 500.ms)
                  .fadeIn(duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}
