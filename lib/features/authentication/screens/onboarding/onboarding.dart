import 'package:ecommerce_pro/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:ecommerce_pro/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:ecommerce_pro/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:ecommerce_pro/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:ecommerce_pro/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
        child: Stack(
          children: [
            /// Scrollable Page
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePageIndicator,
              children: [
                OnBoardingPage(
                  animation: UImages.onboarding1Animation,
                  title: UTexts.onBoardingTitle1,
                  subTitle: UTexts.onBoardingSubTitle1,
                ),
                OnBoardingPage(
                  animation: UImages.onboarding2Animation,
                  title: UTexts.onBoardingTitle2,
                  subTitle: UTexts.onBoardingSubTitle2,
                ),
                OnBoardingPage(
                  animation: UImages.onboarding3Animation,
                  title: UTexts.onBoardingTitle3,
                  subTitle: UTexts.onBoardingSubTitle3,
                ),
                // Lottie.asset(UImages.onboarding2Animation),
                // Lottie.asset(UImages.onboarding3Animation),
              ],
            ),

            /// Indicator
            OnBoardingDotNavigation(),

            /// Bottom Button
            OnboardingNextButton(),

            /// Skip Button
            OnboardingSkipButton(),
          ],
        ),
      ),
    );
  }
}
