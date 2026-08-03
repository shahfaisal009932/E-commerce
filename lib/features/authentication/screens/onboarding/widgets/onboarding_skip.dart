import 'package:ecommerce_pro/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:ecommerce_pro/utils/helper/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    return Obx(
      () => controller.currentIndex.value == 2
          ? SizedBox()
          : Positioned(
              top: UDeviceHelper.getAppBarHeight(),
              right: 0,
              child: TextButton(
                onPressed: controller.skipPage,
                child: Text('Skip'),
              ),
            ),
    );
  }
}
