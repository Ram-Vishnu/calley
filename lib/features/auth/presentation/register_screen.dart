import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/calley_logo.dart';
import '../../../core/widgets/password_field.dart';
import '../../../core/widgets/phone_field.dart';
import '../../settings/presentation/demo_mode_provider.dart';
import 'auth_providers.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  String _countryCode = '+91';
  bool _agreedToTerms = false;
  bool _termsError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _termsError = !_agreedToTerms;
    });

    if (!_formKey.currentState!.validate() || !_agreedToTerms) {
      return;
    }

    final success = await ref.read(authStateProvider.notifier).register(
          username: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          phone: '$_countryCode ${_phoneController.text.trim()}',
        );

    if (mounted) {
      if (success) {
        await ref.read(authStateProvider.notifier).sendOtp(email: _emailController.text.trim());
        if (mounted) {
          context.push('/otp', extra: {
            'email': _emailController.text.trim(),
            'phone': '$_countryCode ${_phoneController.text.trim()}',
          });
        }
      } else {
        final error = ref.read(authStateProvider).error?.toString() ?? 'Registration failed';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error), backgroundColor: context.appColors.error),
        );
      }
    }
  }

  Future<void> _enterDemoMode() async {
    await ref.read(demoModeProvider.notifier).enableDemoMode();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('🚀 Demo Mode Active! Exploring with sample data.'),
          backgroundColor: context.appColors.primary,
        ),
      );
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final authState = ref.watch(authStateProvider);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 12),
                const CalleyLogo(),
                const SizedBox(height: 28),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.outline),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF101828).withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome!',
                        style: AppTextStyles.headlineMedium(colors.textPrimary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Please register to continue',
                        style: AppTextStyles.bodyMedium(colors.textSecondary),
                      ),
                      const SizedBox(height: 20),

                      AppTextField(
                        label: 'Name',
                        hintText: 'Swati',
                        controller: _nameController,
                        validator: Validators.validateName,
                        prefixIcon: Icon(Icons.person_outline, color: colors.textSecondary, size: 20),
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: 'Email address',
                        hintText: 'swati@example.com',
                        controller: _emailController,
                        validator: Validators.validateEmail,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icon(Icons.mail_outline, color: colors.textSecondary, size: 20),
                      ),
                      const SizedBox(height: 16),

                      PasswordField(
                        controller: _passwordController,
                        validator: Validators.validatePassword,
                      ),
                      const SizedBox(height: 16),

                      PhoneField(
                        controller: _phoneController,
                        validator: (val) => Validators.validatePhone(val, countryCode: _countryCode),
                        onCountryChanged: (code) {
                          setState(() {
                            _countryCode = code.dialCode ?? '+91';
                          });
                        },
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                              value: _agreedToTerms,
                              activeColor: colors.primary,
                              onChanged: (val) {
                                setState(() {
                                  _agreedToTerms = val ?? false;
                                  _termsError = false;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _agreedToTerms = !_agreedToTerms;
                                  _termsError = false;
                                });
                              },
                              child: RichText(
                                text: TextSpan(
                                  style: AppTextStyles.bodySmall(colors.textPrimary),
                                  children: [
                                    const TextSpan(text: 'I agree to the '),
                                    TextSpan(
                                      text: 'Terms and Conditions',
                                      style: TextStyle(
                                        color: colors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          context.push('/privacy-policy');
                                        },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_termsError) ...[
                        const SizedBox(height: 4),
                        Text(
                          'You must accept the terms and conditions',
                          style: AppTextStyles.bodySmall(colors.error),
                        ),
                      ],
                      const SizedBox(height: 24),

                      AppButton(
                        text: 'Sign Up',
                        isLoading: authState.isLoading,
                        onPressed: _submit,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Quick Demo Mode Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _enterDemoMode,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.primary,
                      side: BorderSide(color: colors.primary, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: colors.primaryContainer.withOpacity(0.3),
                    ),
                    icon: const Icon(Icons.rocket_launch_outlined, size: 20),
                    label: Text(
                      'Explore in Demo Mode 🚀',
                      style: AppTextStyles.labelLarge(colors.primary),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: AppTextStyles.bodyMedium(colors.textSecondary),
                    ),
                    GestureDetector(
                      onTap: () => context.push('/login'),
                      child: Text(
                        'Sign In',
                        style: AppTextStyles.bodyMedium(colors.primary).copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
