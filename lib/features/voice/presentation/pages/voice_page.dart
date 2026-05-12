import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_card.dart';

class VoicePage extends StatefulWidget {
  const VoicePage({super.key});

  @override
  State<VoicePage> createState() => _VoicePageState();
}

class _VoicePageState extends State<VoicePage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _waveAnimation;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _waveAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Voice Assistant'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Voice waveform visualization
                    SizedBox(
                      height: 200,
                      child: AnimatedBuilder(
                        animation: _waveAnimation,
                        builder: (context, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: List.generate(
                              20,
                              (index) {
                                final waveHeight = _isListening
                                    ? 20 + (_waveAnimation.value * 60 * (index % 2 == 0 ? 1 : 0.5))
                                    : 20.0;
                                return Container(
                                  width: 4,
                                  height: waveHeight,
                                  margin: const EdgeInsets.symmetric(horizontal: 2),
                                  decoration: BoxDecoration(
                                    color: _isListening
                                        ? AppColors.primary
                                        : AppColors.surfaceLight,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gapXXL),
                    // Status text
                    Text(
                      _isListening ? 'Listening...' : 'Tap to speak',
                      style: AppTextStyles.headlineMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gapSM),
                    Text(
                      _isListening
                          ? 'Say something like "Take my medicine"'
                          : 'Voice commands are ready',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Voice button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
              child: GestureDetector(
                onTap: _toggleListening,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: _isListening
                        ? AppColors.errorGradient
                        : AppColors.primaryGradient,
                    shape: BoxShape.circle,
                    boxShadow: _isListening
                        ? AppColors.glowShadow(AppColors.error)
                        : AppColors.glowShadow(AppColors.primary),
                  ),
                  child: Icon(
                    _isListening ? Icons.mic : Icons.mic_none,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gapLG),
            // Quick commands
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPaddingLG,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Commands',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapMD),
                  AppCard(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.mic,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppSpacing.gapMD),
                        Expanded(
                          child: Text(
                            '"Take my medicine"',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapSM),
                  AppCard(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.mic,
                          color: AppColors.secondary,
                        ),
                        const SizedBox(width: AppSpacing.gapMD),
                        Expanded(
                          child: Text(
                            '"Set a reminder"',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gapSM),
                  AppCard(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.mic,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: AppSpacing.gapMD),
                        Expanded(
                          child: Text(
                            '"How\'s my health?"',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
