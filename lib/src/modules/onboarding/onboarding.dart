import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:travello/core/utility/local/shared_preferance.dart';
import 'package:travello/core/utility/routes/routes.dart';
import 'package:travello/core/value/assets/image_assets.dart';
import 'package:travello/core/value/colors/colors.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, dynamic>> onboardData = [
    {
      "image": SvgImageAssets.onBoardingOneSvg,
      "titleLine1": "Explore the",
      "titleLine2": "world easily",
      "description": "To your desire",
    },
    {
      "image": SvgImageAssets.onBoardingTwoSvg,
      "titleLine1": "Reach the",
      "titleLine2": "unknown spot",
      "description": "To your destination",
    },
    {
      "image": SvgImageAssets.onBoardingThreeSvg,
      "titleLine1": "Make connects",
      "titleLine2": "with Travello",
      "description": "To your fream trip",
    },
  ];

  Future<void> _completeOnboarding() async {
    await Sharedpreferance().setOnboardingSeen();
    Get.offAllNamed(AppRoutes.loginView);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          onboardData[index]["image"]!,
                          height: MediaQuery.of(context).size.height * 0.45,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 40),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              onboardData[index]["titleLine1"]!,
                              style: const TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              onboardData[index]["titleLine2"]!,
                              style: const TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Text(
                          onboardData[index]["description"]!,
                          style: const TextStyle(
                            fontSize: 20,
                            color: TColor.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: onboardData.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: TColor.primary,
                      dotColor: TColor.secondary,
                      dotHeight: 10,
                      dotWidth: 10,
                      expansionFactor: 4,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (currentPage == onboardData.length - 1) {
                        _completeOnboarding();
                      } else {
                        _pageController.nextPage(
                          duration: Duration(microseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                      iconColor: Colors.white,
                      backgroundColor: Colors.black,
                    ),
                    child: Icon(
                      currentPage == onboardData.length - 1
                          ? Icons.check_outlined
                          : Icons.arrow_forward_ios_rounded,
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
