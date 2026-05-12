import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/constants/string_constants.dart';
import 'package:medipulse_ai/core/theme/app_colors.dart';
import 'package:medipulse_ai/core/theme/app_decorations.dart';
import 'package:medipulse_ai/core/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/utils/validators.dart';
import 'package:medipulse_ai/core/utils/formatters.dart';

class PhoneLoginScreen extends ConsumerStatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  ConsumerState<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends ConsumerState<PhoneLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleSendOTP() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate sending OTP
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => OTPVerificationScreen(
              phone: _phoneController.text,
              email: '',
              isEmail: false,
            ),
          ),
        );
      }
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
                    Icons.phone_android,
                    size: 50,
                    color: AppColors.textPrimary,
                  ),
                ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                const SizedBox(height: 24),

                // Title
                Text(
                  'Login with Phone',
                  style: AppTextStyles.h3,
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 8),

                // Description
                Text(
                  'Enter your phone number to receive a verification code',
                  style: AppTextStyles.textMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 48),

                // Phone Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppDecorations.glassCard,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Phone Field
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            TextInputFormatter.withFunction(
                              (oldValue, newValue) {
                                return TextInputFormatters.formatPhoneInput(
                                  newValue.text,
                                );
                              },
                            ),
                          ],
                          decoration: AppDecorations.inputDecoration(
                            hintText: '+91 XXXXX XXXXX',
                            prefixIcon: const Icon(Icons.phone_outlined),
                          ),
                          style: AppTextStyles.bodyMedium,
                          validator: Validators.validatePhone,
                        ).animate().fadeIn(delay: 400.ms),
                        const SizedBox(height: 24),

                        // Send OTP Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _handleSendOTP,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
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
                                  'Send OTP',
                                  style: AppTextStyles.buttonLarge,
                                ),
                        ).animate().fadeIn(delay: 450.ms),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
