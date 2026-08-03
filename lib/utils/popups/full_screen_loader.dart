import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:ecommerce_pro/utils/popups/animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class UFullScreenLoader {
  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: UHelperFunctions.isDarkMode(Get.context!)
              ? UColors.dark
              : UColors.white,
              width: double.infinity,
              height: double.infinity,
              child: Column(children: [
                /// Extra Space
                SizedBox(height: 250,),

                /// Animation
                UAnimationLoader(text:text)
              ],),
        ),
      ),
    );
  }

  static void stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}
