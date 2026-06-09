import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    debugPrint('=== LOGIN ATTEMPT ===');
    debugPrint('Login button clicked');
    debugPrint('Email being submitted: $email');

    if (email.isEmpty || password.isEmpty) {
      debugPrint('Validation failed: Empty email or password');
      _showSnack('Please enter your email and password');
      return;
    }

    final success =
        await ref.read(authProvider.notifier).login(email, password);
    debugPrint('Login result success: $success');
    if (!mounted) return;

    if (!success) {
      _showSnack(ref.read(authProvider).error ?? 'Login failed');
    }
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(color: Colors.white)),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        backgroundColor: AppColors.gray900,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authProvider).isLoading;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: Stack(
        children: [
          // Warm radial glow top-right
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.amber500.withValues(alpha: 0.18),
                    AppColors.amber500.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // Bottom-left soft green glow
          Positioned(
            bottom: -40,
            left: -40,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary500.withValues(alpha: 0.12),
                    AppColors.primary500.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // ── Logo row ──────────────────────────────────────
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.primary600,
                          borderRadius: BorderRadius.circular(13),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary600.withValues(alpha: 0.28),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.location_on_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'FieldTrack',
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.gray900,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: -0.15, end: 0, curve: Curves.easeOut),

                  const SizedBox(height: 48),

                  // ── Headline ──────────────────────────────────────
                  Text(
                    'Welcome back',
                    style: GoogleFonts.inter(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : AppColors.gray900,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  )
                      .animate(delay: 80.ms)
                      .fadeIn(duration: 450.ms)
                      .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

                  const SizedBox(height: 6),

                  Text(
                    'Sign in to continue to your workspace',
                    style: AppTypography.body(color: isDark ? AppColors.gray400 : AppColors.gray500),
                  )
                      .animate(delay: 130.ms)
                      .fadeIn(duration: 400.ms),

                  const SizedBox(height: 36),

                  // ── Card ──────────────────────────────────────────
                  Container(
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: isDark ? Border.all(color: AppColors.darkBorder) : null,
                      boxShadow: isDark ? null : [
                        BoxShadow(
                          color: AppColors.gray900.withValues(alpha: 0.06),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                        BoxShadow(
                          color: AppColors.gray900.withValues(alpha: 0.03),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Email
                        const _FieldLabel(label: 'Email'),
                        const SizedBox(height: 8),
                        _InputField(
                          controller: _emailController,
                          focusNode: _emailFocus,
                          hint: 'you@company.com',
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: Icons.mail_outline_rounded,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) => _passwordFocus.requestFocus(),
                        ),

                        const SizedBox(height: 18),

                        // Password
                        const _FieldLabel(label: 'Password'),
                        const SizedBox(height: 8),
                        _InputField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          hint: '••••••••',
                          obscureText: _obscurePassword,
                          prefixIcon: Icons.lock_outline_rounded,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _handleLogin(),
                          suffixWidget: GestureDetector(
                            onTap: () => setState(
                                () => _obscurePassword = !_obscurePassword),
                            child: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 18,
                              color: AppColors.gray500,
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Forgot password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 4),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Forgot password?',
                              style: AppTypography.bodySm(
                                      color: AppColors.primary600)
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate(delay: 200.ms)
                      .fadeIn(duration: 450.ms)
                      .slideY(begin: 0.12, end: 0, curve: Curves.easeOut),

                  const SizedBox(height: 20),

                  // ── Sign In button ─────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary600,
                          disabledBackgroundColor:
                              AppColors.primary600.withValues(alpha: 0.55),
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation(
                                      Colors.white),
                                ),
                              )
                            : Text(
                                'Sign In',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.2,
                                ),
                              ),
                      ),
                    ),
                  )
                      .animate(delay: 320.ms)
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

                  const SizedBox(height: 28),

                  // ── Biometric divider ──────────────────────────────
                  Row(
                    children: [
                      const Expanded(
                        child: Divider(
                          color: AppColors.gray200,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'or',
                          style: AppTypography.bodySm(
                              color: AppColors.gray500),
                        ),
                      ),
                      const Expanded(
                        child: Divider(
                          color: AppColors.gray200,
                          thickness: 1,
                        ),
                      ),
                    ],
                  )
                      .animate(delay: 380.ms)
                      .fadeIn(duration: 400.ms),

                  const SizedBox(height: 16),

                  // Biometric button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.gray900,
                        side: const BorderSide(
                            color: AppColors.gray200, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        backgroundColor: Colors.white,
                      ),
                      icon: const Icon(
                        Icons.fingerprint_rounded,
                        size: 22,
                        color: AppColors.primary600,
                      ),
                      label: Text(
                        'Biometric Login',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray900,
                        ),
                      ),
                    ),
                  )
                      .animate(delay: 420.ms)
                      .fadeIn(duration: 400.ms),

                  const SizedBox(height: 32),

                  // Footer note
                  Center(
                    child: Text(
                      'Access is restricted to authorized personnel only.',
                      style: AppTypography.caption(color: AppColors.gray500)
                          .copyWith(height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  )
                      .animate(delay: 500.ms)
                      .fadeIn(duration: 400.ms),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Helper widgets ─────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.gray300 : AppColors.gray800,
        letterSpacing: 0.1,
      ),
    );
  }
}

class _InputField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hint;
  final TextInputType keyboardType;
  final IconData prefixIcon;
  final bool obscureText;
  final Widget? suffixWidget;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;

  const _InputField({
    required this.controller,
    required this.focusNode,
    required this.hint,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixWidget,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  @override
  State<_InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<_InputField> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(() {
      if (mounted) setState(() => _focused = widget.focusNode.hasFocus);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: _focused 
            ? (isDark ? AppColors.darkElevated : Colors.white) 
            : (isDark ? AppColors.darkSurface : AppColors.gray100),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _focused ? AppColors.primary500 : (isDark ? AppColors.darkBorder : AppColors.gray200),
          width: _focused ? 1.5 : 1.0,
        ),
        boxShadow: _focused
            ? [
                BoxShadow(
                  color: AppColors.primary600.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                )
              ]
            : [],
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        onSubmitted: widget.onSubmitted,
        style: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : AppColors.gray900,
        ),
        decoration: InputDecoration(
          filled: false, // Prevents theme filled color from overriding the container
          hintText: widget.hint,
          hintStyle: AppTypography.body(color: isDark ? AppColors.gray500 : AppColors.gray400),
          prefixIcon: Icon(
            widget.prefixIcon,
            size: 18,
            color: _focused ? AppColors.primary600 : (isDark ? AppColors.gray500 : AppColors.gray400),
          ),
          suffixIcon: widget.suffixWidget != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: widget.suffixWidget,
                )
              : null,
          suffixIconConstraints:
              const BoxConstraints(minWidth: 0, minHeight: 0),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 14,
          ),
          isDense: true,
        ),
      ),
    );
  }
}

