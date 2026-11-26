import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/calley_logo.dart';
import 'auth_providers.dart';

class OtpScreen extends ConsumerStatefulWidget {
  final String email;
  final String phone;

  const OtpScreen({
    super.key,
    required this.email,
    required this.phone,
  });

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();
  int _secondsRemaining = 30;
  Timer? _timer;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _secondsRemaining = 30;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    final otp = _pinController.text.trim();
    if (otp.length != 6) {
      setState(() {
        _hasError = true;
      });
      return;
    }

    final success = await ref.read(authStateProvider.notifier).verifyOtp(
          email: widget.email,
          otp: otp,
        );

    if (mounted) {
      if (success) {
        context.go('/home');
      } else {
        setState(() {
          _hasError = true;
        });
        final error = ref.read(authStateProvider).error?.toString() ?? 'Invalid OTP code';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error), backgroundColor: context.appColors.error),
        );
      }
    }
  }

  Future<void> _resendOtp() async {
    if (_secondsRemaining > 0) return;
    _startTimer();
    final success = await ref.read(authStateProvider.notifier).sendOtp(email: widget.email);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'OTP resent successfully!' : 'Failed to resend OTP.'),
          backgroundColor: success ? context.appColors.success : context.appColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final authState = ref.watch(authStateProvider);

    final defaultPinTheme = PinTheme(
      width: 46,
      height: 52,
      textStyle: AppTextStyles.titleLarge(colors.textPrimary),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _hasError ? colors.error : colors.outline),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: _hasError ? colors.error : colors.primary, width: 2),
      ),
    );

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              const SizedBox(height: 12),
              const CalleyLogo(),
              const SizedBox(height: 32),

              Container(
                padding: const EdgeInsets.all(24),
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
                  children: [
                    Text(
                      'Whatsapp OTP Verification',
                      style: AppTextStyles.headlineMedium(colors.textPrimary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Please ensure that the email id mentioned is valid, we have sent an OTP to your email (${widget.email.isNotEmpty ? widget.email : widget.phone})',
                      style: AppTextStyles.bodyMedium(colors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),

                    Pinput(
                      length: 6,
                      controller: _pinController,
                      focusNode: _focusNode,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      onChanged: (_) {
                        if (_hasError) {
                          setState(() {
                            _hasError = false;
                          });
                        }
                      },
                      onCompleted: (_) => _verifyOtp(),
                    ),
                    const SizedBox(height: 28),

                    AppButton(
                      text: 'Verify',
                      isLoading: authState.isLoading,
                      onPressed: _verifyOtp,
                    ),
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Didn't receive OTP code? ",
                          style: AppTextStyles.bodySmall(colors.textSecondary),
                        ),
                        GestureDetector(
                          onTap: _secondsRemaining == 0 ? _resendOtp : null,
                          child: Text(
                            _secondsRemaining > 0
                                ? 'Resend in ${_secondsRemaining}s'
                                : 'Resend OTP',
                            style: AppTextStyles.bodySmall(
                              _secondsRemaining == 0 ? colors.primary : colors.textSecondary,
                            ).copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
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
