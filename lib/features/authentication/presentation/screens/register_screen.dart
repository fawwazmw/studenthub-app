import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/app_error.dart';
import '../../../../shared/widgets/app_toast.dart';
import '../../../../shared/widgets/web3_decorations.dart';
import '../../../../shared/l10n/app_localizations.dart';
import '../providers/state/auth_notifier.dart';

@RoutePage()
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool _obscurePassword = true;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
              ? [AppColors.bgDark, const Color(0xFF1A1B3E), AppColors.bgDark]
              : [const Color(0xFFF5F7FA), const Color(0xFFE8EDF2), const Color(0xFFF5F7FA)],
          ),
        ),
        child: Stack(
          children: [
            // Animated background particles
            if (isDark) ...List.generate(15, (index) => _buildParticle(index)),
            
            // Main content
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    
                    // Header with gradient
                    Center(
                      child: Column(
                        children: [
                          // Logo with glow
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.gradientSuccess,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.accent.withOpacity(0.5),
                                  blurRadius: 30,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.person_add_rounded,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 24),
                          
                          // Title with gradient
                          GradientText(
                            text: l10n.authCreateAccount,
                            gradient: AppColors.gradientSuccess,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.authRegister,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 40),
                    
                    const SizedBox(height: 32),
                    
                    // Name field
                    _buildLabel(l10n.authName),
                    const SizedBox(height: 8),
                    _buildTextField(
                      controller: nameCtrl,
                      hint: l10n.authEnterName,
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.name,
                    ),

                    const SizedBox(height: 20),

                    // Email field
                    _buildLabel(l10n.authEmail),
                    const SizedBox(height: 8),
                    _buildTextField(
                      controller: emailCtrl,
                      hint: l10n.authEnterEmail,
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 20),

                    // Password field
                    _buildLabel(l10n.authPassword),
                    const SizedBox(height: 8),
                    _buildTextField(
                      controller: passCtrl,
                      hint: l10n.authEnterPassword,
                      icon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.textTertiary,
                        ),
                        onPressed: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Error message
                    if (state.error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: AppError(message: state.error!),
                      ),
                    
                    // Create account button with gradient
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: state.isLoading
                              ? null
                              : AppColors.gradientSuccess,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: state.isLoading
                              ? null
                              : [
                                  BoxShadow(
                                    color: AppColors.accent.withOpacity(0.4),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                        ),
                        child: ElevatedButton(
                          onPressed: state.isLoading
                              ? null
                              : () async {
                                  // Validate inputs
                                  if (nameCtrl.text.trim().isEmpty) {
                                    AppToast.warning(l10n.errorsNameRequired);
                                    return;
                                  }
                                  if (emailCtrl.text.trim().isEmpty) {
                                    AppToast.warning(l10n.errorsEmailRequired);
                                    return;
                                  }
                                  if (passCtrl.text.trim().isEmpty) {
                                    AppToast.warning(l10n.errorsPasswordRequired);
                                    return;
                                  }
                                  if (passCtrl.text.length < 6) {
                                    AppToast.warning(l10n.errorsPasswordTooShort);
                                    return;
                                  }

                                  // Attempt register
                                  await notifier.register(
                                    nameCtrl.text.trim(),
                                    emailCtrl.text.trim(),
                                    passCtrl.text.trim(),
                                  );

                                  // Check result
                                  if (context.mounted) {
                                    final currentState = ref.read(authNotifierProvider);

                                    if (currentState.token != null) {
                                      // Success - navigate to app
                                      AppToast.success(l10n.authRegisterSuccess);
                                      context.router.replaceNamed('/app');
                                    } else if (currentState.error != null) {
                                      // Error - show toast notification
                                      AppToast.error(currentState.error!);
                                    }
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: state.isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.rocket_launch, color: Colors.white),
                                    const SizedBox(width: 12),
                                    Text(
                                      l10n.authCreateAccount,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Divider with text
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.border,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColors.border,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Login link
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${l10n.authAlreadyHaveAccount} ",
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => context.router.replaceNamed('/login'),
                            child: GradientText(
                              text: l10n.authSignIn,
                              gradient: AppColors.gradientSuccess,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: Web3Decorations.glass(
        borderColor: AppColors.border,
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: AppColors.textTertiary,
          ),
          prefixIcon: Icon(icon, color: AppColors.accent),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildParticle(int index) {
    final random = math.Random(index);
    final size = random.nextDouble() * 4 + 2;
    final left = random.nextDouble() * MediaQuery.of(context).size.width;
    final top = random.nextDouble() * MediaQuery.of(context).size.height;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final offset = math.sin(
              (_animationController.value + random.nextDouble()) *
                  2 *
                  math.pi,
            ) *
            20;

        return Positioned(
          left: left + offset,
          top: top,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accent.withOpacity(0.3),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withOpacity(0.2),
                  blurRadius: 10,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
