import 'package:flutter/material.dart';
import 'navbar.dart';

class OnboardingData {
  final String imagePath;
  final String title;
  final String? subtitle;

  const OnboardingData({
    required this.imagePath,
    required this.title,
    this.subtitle,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingData> _pages = const [
    OnboardingData(
      imagePath: 'assets/onboarding/Group.png',
      title: 'Welcome To Islmi App',
      subtitle: null,
    ),
    OnboardingData(
      imagePath: 'assets/onboarding/Frame 3.png',
      title: 'Welcome To Islami',
      subtitle: 'We Are Very Excited To Have You In Our Community',
    ),
    OnboardingData(
      imagePath: 'assets/onboarding/Frame 3 (1).png',
      title: 'Reading the Quran',
      subtitle: 'Read, and your Lord is the Most Generous',
    ),
    OnboardingData(
      imagePath: 'assets/onboarding/Frame 3 (2).png',
      title: 'Bearish',
      subtitle: 'Praise the name of your Lord, the Most High',
    ),
    OnboardingData(
      imagePath: 'assets/onboarding/Frame 3 (3).png',
      title: 'Holy Quran Radio',
      subtitle:
          'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];

  void _onFinish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const NavBar()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFE2BE7F); // Gold theme color from design
    const backgroundColor = Color(0xFF202020); // Dark background

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Header: Mosque pattern & Islami logo
            Column(
              children: [
                Image.asset(
                  'assets/onboarding/Mosque-01 1.png',
                  height: 60,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(height: 60),
                ),
                const SizedBox(height: 8),
                Image.asset(
                  'assets/onboarding/Islami.png',
                  height: 32,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Text(
                    'Islami',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Onboarding Pages View
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Center(
                            child: Image.asset(
                              page.imagePath,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: primaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (page.subtitle != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            page.subtitle!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: primaryColor,
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ],
                        const SizedBox(height: 32),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Footer: Back Button, Dot Indicators, Next/Finish Button
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button (Invisible on first page to preserve layout)
                  Opacity(
                    opacity: _currentIndex > 0 ? 1.0 : 0.0,
                    child: TextButton(
                      onPressed: _currentIndex > 0
                          ? () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          : null,
                      child: const Text(
                        'Back',
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  // Indicator Dots
                  Row(
                    children: List.generate(_pages.length, (index) {
                      final isSelected = _currentIndex == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        height: 8,
                        width: isSelected ? 24 : 8,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),

                  // Next or Finish Button
                  TextButton(
                    onPressed: () {
                      if (_currentIndex < _pages.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _onFinish();
                      }
                    },
                    child: Text(
                      _currentIndex == _pages.length - 1 ? 'Finish' : 'Next',
                      style: const TextStyle(
                        color: primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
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
