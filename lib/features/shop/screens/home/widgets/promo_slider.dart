import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_pro/commom/widgets/images/rounded_image.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/shimmer_effect.dart';
import 'package:ecommerce_pro/features/shop/controllers/banner/banner_controller.dart';
import 'package:ecommerce_pro/features/shop/screens/home/widgets/banners_dot_navigation.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class UPromoSlider extends StatelessWidget {
  const UPromoSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final bannerController = Get.put(BannerController());
    return Obx(() {
      if (bannerController.isLoading.value) {
        return UShimmerEffect(width: double.infinity, height: 190);
      }
      if (bannerController.banners.isEmpty) {
        return Text('Banners Not Found');
      }
      return Column(
        children: [
          /// Slider
          CarouselSlider(
            items: bannerController.banners
                .map(
                  (banner) => URoundedImage(
                    imageUrl: banner.imageUrl,
                    isNetworkImage: true,
                    onTap: () => Get.toNamed(banner.targetScreen),
                  ),
                )
                .toList(),
            options: CarouselOptions(
              viewportFraction: 1.0,
              onPageChanged: (index, reason) => bannerController.onPageChanged(index),
              
            ),
            carouselController: bannerController.carouselController,
          ),
          SizedBox(height: USizes.spaceBtwItems),

          BannersDotNavigation(),
        ],
      );
    });
  }
}
