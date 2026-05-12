import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/constants/string_constants.dart';
import 'package:medipulse_ai/core/theme/app_colors.dart';
import 'package:medipulse_ai/core/theme/app_decorations.dart';
import 'package:medipulse_ai/core/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/utils/validators.dart';
import 'package:medipulse_ai/features/auth/domain/usecases/verify_otp_usecase.dart';

class OTPVerificationScreen extends ConsumerStatefulWidget {

  const OTPVerificationScreen({
    super.key,
    required this.email,
    required this.phone,
    this.isEmail = true,
  });
  final String email;
  final String phone;
  final bool isEmail;

  @override
  ConsumerState<OTPVerificationScreen> createState() =>
      _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends ConsumerState<OTPVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> _otpControllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  bool _isLoading = false;
  int _resendTimer = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _resendTimer > 0) {
        setState(() {
          _resendTimer--;
        });
        _startResendTimer();
      } else if (mounted) {
        setState(() {
          _canResend = true;
        });
      }
    });
  }

  void _handleOTPChange(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  Future<void> _handleVerify() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final otp = _otpControllers.map((c) => c.text).join();

      if (widget.isEmail) {
        // Handle email OTP verification
        // await ref.read(verifyOtpUseCaseProvider).callEmail(
        //       email: widget.email,
        //       otp: otp,
        //     );
      } else {
        // Handle phone OTP verification
      }

      setState(() {
        _isLoading = false;
      });

      // Navigate to next screen
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/home');
      }
    }
  }

  Future<void> _handleResend() async {
    if (_canResend) {
      setState(() {
        _resendTimer = 30;
        _canResend = false;
      });

      if (widget.isEmail) {
        // await ref.read(verifyOtpUseCaseProvider).resendEmailOTP(
        //       email: widget.email,
        //     );
      } else {
        // await ref.read(verifyOtpUseCaseProvider).sendPhoneOTP(
        //       phone: widget.phone,
        //     );
      }

      _startResendTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: AppColors.primaryGradient,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sms_outlined,
                    size: 50,
                    color: AppColors.textPrimary,
                  ),
                ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                const SizedBox(height: 24),

                // Title
                Text(
                  StringConstants.verifyOtp,
                  style: AppTextStyles.h3,
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 8),

                // Description
                Text(
                  widget.isEmail
                      ? 'We\'ve sent a 6-digit code to ${widget.email}'
                      : 'We\'ve sent a 6-digit code to ${widget.phone}',
                  style: AppTextStyles.textMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 48),

                // OTP Input
                Form(
                  key: _formKey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(6, (index) {
                      return SizedBox(
                        width: 50,
                        height: 60,
                        child: TextFormField(
                          controller: _otpControllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.h4,
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: AppColors.surfaceLight,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.border,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                          ),
                          onChanged: (value) => _handleOTPChange(index, value),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return '';
                            }
                            return null;
                          },
                        ),
                      );
                    }),
                  ),
                ).animate().fadeIn(delay: 400.ms),
                const SizedBox(height: 24),

                // Resend OTP
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Didn\'t receive the code? ',
                      style: AppTextStyles.textSmall,
                    ),
                    if (_canResend)
                      TextButton(
                        onPressed: _handleResend,
                        child: Text(
                          StringConstants.resendOtp,
                          style: AppTextStyles.link,
                        ),
                      )
                    else
                      Text(
                        'Resend in $_resendTimer seconds',
                        style: AppTextStyles.textSmall,
                      ),
                  ],
                ).animate().fadeIn(delay: 450.ms),
                const SizedBox(height: 32),

                // Verify Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleVerify,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.textPrimary,
                              ),
                            ),
                          )
                        : Text(
                            StringConstants.verifyOtp,
                            style: AppTextStyles.buttonLarge,
                          ),
                  ),
                ).animate().fadeIn(delay: 500.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
