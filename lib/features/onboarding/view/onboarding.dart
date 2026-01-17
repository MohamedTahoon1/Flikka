import 'package:flikka_app/features/auth/view/login_screen.dart';
import 'package:flikka_app/features/onboarding/widgets/page_view_item.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController pageController = PageController();
  @override
  void dispose() {
    pageController.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            children: [
              PageViewItem(
                onPressed: () => pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                ),
                img: "assets/images/onboarding1.png",
                title: "Confidence in your words",
                subTitle:
                    "With conversation-based learning, you\'ll be talking from lesson one",
              ),
              PageViewItem(
                onPressed: () => pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                ),
                img: "assets/images/onboarding2.png",
                title: "Take your time to learn",
                subTitle:
                    "Develop a habit of learning and make it a part of your daily routine",
              ),
              PageViewItem(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                ),
                img: "assets/images/onboarding3.png",
                title: "The lessons you need to learn",
                subTitle:
                    "Using a variety of learning styles to learn and retain",
              ),
            ],
          ),

          Align(
            alignment: Alignment(0.01, -0.0),
            child: SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: WormEffect(
                activeDotColor: Colors.deepOrange,
                dotHeight: 10,
                dotWidth: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
