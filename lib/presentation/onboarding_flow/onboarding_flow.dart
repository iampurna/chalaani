import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/onboarding_page_widget.dart';

/// Onboarding Flow screen that introduces new users to the app
/// Implements privacy-first invoice creation education through swipeable screens
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Onboarding pages data
  final List<Map<String, dynamic>> _onboardingPages = [
    {
      'title': 'Create Invoices Offline',
      'description':
          'Generate professional invoices anytime, anywhere without internet connection. Your data stays on your device.',
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_16e9b9756-1766485770841.png',
      'semanticLabel':
          'Illustration of a smartphone displaying invoice creation interface with offline mode indicator',
      'iconName': 'cloud_off',
      'iconColor': Color(0xFF2563EB),
    },
    {
      'title': 'Your Privacy Matters',
      'description':
          'No accounts, no cloud sync, no tracking. Complete ownership and control of your invoice data with local encryption.',
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1a12b885d-1764872018089.png',
      'semanticLabel':
          'Shield icon with lock symbol representing data privacy and security protection',
      'iconName': 'security',
      'iconColor': Color(0xFF059669),
    },
    {
      'title': 'Professional Results',
      'description':
          'Export high-quality PDFs and images with embedded fonts and logos. Multiple templates for every business need.',
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_149c5b97f-1764776314464.png',
      'semanticLabel':
          'Professional invoice document mockup on mobile device with clean layout and business branding',
      'iconName': 'description',
      'iconColor': Color(0xFFD97706),
    },
    {
      'title': 'Earn Rewards',
      'description':
          'Watch optional ads to earn coins. Unlock premium templates, remove watermarks, and get extra features.',
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1d45e6c78-1766485769982.png',
      'semanticLabel':
          'Golden coins with star icons representing reward system and premium feature unlocks',
      'iconName': 'stars',
      'iconColor': Color(0xFFF59E0B),
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    HapticFeedback.lightImpact();
  }

  void _skipOnboarding() {
    HapticFeedback.mediumImpact();
    Navigator.pushReplacementNamed(context, '/business-profile-setup');
  }

  void _nextPage() {
    HapticFeedback.lightImpact();
    if (_currentPage < _onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _skipOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with skip button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _skipOnboarding,
                    child: Text(
                      'Skip',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Page view with onboarding screens
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _onboardingPages.length,
                itemBuilder: (context, index) {
                  return OnboardingPageWidget(
                    title: _onboardingPages[index]['title'] as String,
                    description:
                        _onboardingPages[index]['description'] as String,
                    imageUrl: _onboardingPages[index]['image'] as String,
                    semanticLabel:
                        _onboardingPages[index]['semanticLabel'] as String,
                    iconName: _onboardingPages[index]['iconName'] as String,
                    iconColor: _onboardingPages[index]['iconColor'] as Color,
                  );
                },
              ),
            ),

            // Bottom section with page indicator and button
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Page indicator dots
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _onboardingPages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: theme.colorScheme.primary,
                      dotColor: theme.colorScheme.outline.withValues(
                        alpha: 0.3,
                      ),
                      dotHeight: 8,
                      dotWidth: 8,
                      expansionFactor: 4,
                      spacing: 8,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Next/Get Started button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _currentPage == _onboardingPages.length - 1
                                ? 'Get Started'
                                : 'Next',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (_currentPage < _onboardingPages.length - 1) ...[
                            const SizedBox(width: 8),
                            CustomIconWidget(
                              iconName: 'arrow_forward',
                              color: theme.colorScheme.onPrimary,
                              size: 20,
                            ),
                          ],
                        ],
                      ),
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
