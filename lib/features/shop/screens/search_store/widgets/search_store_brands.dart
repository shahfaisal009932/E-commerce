import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/screens/brands/all_brands.dart';
import 'package:ecommerce_pro/features/shop/screens/brands/brand_products.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_pro/commom/widgets/image_text/vertical_image_text.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/features/shop/controllers/brand/brand_controller.dart';
import 'package:get/get.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';

class SearchStoreBrands extends StatelessWidget {
  const SearchStoreBrands({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandController());
    bool dark = UHelperFunctions.isDarkMode(context);
    return Obx(() {
      /// [State] -loading
      if (controller.isLoading.value) {
        Center(child: CircularProgressIndicator());
      }

      /// [State] -Empty
      if (controller.allBrands.isEmpty) {
        Text("No Brands Found!");
      }

      /// [State] - Data Found
      List<BrandModel> brands = controller.allBrands.take(10).toList();
      return Column(
        children: [
          USectionHeading(
            title: 'Brands',
            onPressed: () => Get.to(() => BrandScreen()),
          ),
          SizedBox(height: USizes.spaceBtwItems),
          Wrap(
            spacing: USizes.spaceBtwItems,
            runSpacing: USizes.spaceBtwItems,
            children: brands
                .map(
                  (brand) => UVerticalImageText(
                    onTap: () => Get.to(
                      () =>
                          BrandProductsScreen(title: brand.name, brand: brand),
                    ),
                    title: brand.name,
                    image: brand.image,
                    textColor: dark ? UColors.white : UColors.black,
                  ),
                )
                .toList(),
          ),
        ],
      );
    });
  }
}
