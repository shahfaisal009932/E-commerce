import 'package:ecommerce_pro/utils/helper/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.animation,
    required this.title,
    required this.subTitle,
  });

  final String animation;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        // left: USizes.defaultSpace,
        // right: USizes.defaultSpace,
        top: UDeviceHelper.getAppBarHeight(),
      ),
      child: Column(
        children: [
          /// Animation
          Lottie.asset(animation),

          /// Title
          Text(title, style: Theme.of(context).textTheme.headlineMedium),

          /// Subtitle
          Text(
            subTitle,
            textAlign: TextAlign.center,
            // style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }
}
