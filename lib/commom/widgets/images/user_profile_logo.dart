import 'package:ecommerce_pro/commom/widgets/images/circular_image.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/shimmer_effect.dart';
import 'package:ecommerce_pro/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class UserProfileLogo extends StatelessWidget {
  const UserProfileLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Obx(() {
      bool isProfileAvailable = controller.user.value.profilePicture.isNotEmpty;

      // Loading State
      if (controller.isProfileUploading.value) {
        return UShimmerEffect(width: 120, height: 120, radius: 120);
      }
      
      return UCircularImage(
        image: isProfileAvailable
            ? controller.user.value.profilePicture
            : UImages.profileLogo,
        width: 120,
        height: 120,
        borderWidth: 5.0,
        padding: 0,
        isNetworkImage: isProfileAvailable,
      );
    });
  }
}
