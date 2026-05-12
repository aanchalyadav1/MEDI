import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_button.dart';
import 'package:medipulse_ai/core/navigation/app_router.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingSlide> _slides = [
    OnboardingSlide(
      icon: Icons.medication_rounded,
      title: 'Smart Medicine Management',
      description:
          'Never miss a dose with intelligent reminders and tracking for all your medications.',
    ),
    OnboardingSlide(
      icon: Icons.health_and_safety_rounded,
      title: 'AI Health Companion',
      description:
          'Get personalized health insights and recommendations powered by advanced AI technology.',
    ),
    OnboardingSlide(
      icon: Icons.family_restroom_rounded,
      title: 'Family & Caregiver Support',
      description:
          'Connect with your family and caregivers for coordinated healthcare management.',
    ),
    OnboardingSlide(
      icon: Icons.insights_rounded,
      title: 'Health Analytics',
      description:
          'Track your health journey with comprehensive analytics and wellness insights.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _skipOnboarding() {
    _completeOnboarding();
  }

  void _completeOnboarding() {
    // TODO: Mark onboarding as complete in local storage
    context.go(AppRouter.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.paddingLG),
                child: TextButton(
                  onPressed: _skipOnboarding,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingSlideWidget(slide: _slides[index]);
                },
              ),
            ),
            // Page indicators
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.paddingLG),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: _currentPage == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? AppColors.primary
                          : AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
            // Continue button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.paddingXL),
              child: AppButton(
                text: _currentPage == _slides.length - 1
                    ? 'Get Started'
                    : 'Continue',
                onPressed: _nextPage,
                isFullWidth: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingSlide {

  OnboardingSlide({
    required this.icon,
    required this.title,
    required this.description,
  });
  final IconData icon;
  final String title;
  final String description;
}

class OnboardingSlideWidget extends StatelessWidget {

  const OnboardingSlideWidget({
    super.key,
    required this.slide,
  });
  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(50),
              boxShadow: AppColors.glowShadow(AppColors.primary),
            ),
            child: Icon(
              slide.icon,
              size: 100,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.gapXXL),
          Text(
            slide.title,
            style: AppTextStyles.headlineMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.gapMD),
          Text(
            slide.description,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
