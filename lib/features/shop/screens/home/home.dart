import 'package:ecommerce_pro/commom/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_pro/commom/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_pro/commom/widgets/text_fields/search_bar.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/home/home_controller.dart';
import 'package:ecommerce_pro/features/shop/screens/all_products/all_products.dart';
import 'package:ecommerce_pro/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:ecommerce_pro/features/shop/screens/home/widgets/home_categories.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/primary_header_container.dart';
import 'package:ecommerce_pro/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Upper Part
            Stack(
              children: [
                /// Total Height + 20
                SizedBox(height: USizes.homePrimaryHeaderHeight + 10),

                /// Primary Header Container
                UPrimaryHeaderContainer(
                  height: USizes.homePrimaryHeaderHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// App Bar
                      UHomeAppBar(),
                      SizedBox(height: USizes.spaceBtwSections),

                      /// Home Categories
                      UHomeCategories(),
                    ],
                  ),
                ),

                /// Search Bar
                USearchBar(),
              ],
            ),

            /// Lower Part
            Padding(
              padding: const EdgeInsets.only(
                left: USizes.defaultSpace,
                right: USizes.defaultSpace,
                top: USizes.defaultSpace - 4,
                bottom: USizes.defaultSpace,
              ),
              child: Column(
                children: [
                  /// Banner
                  UPromoSlider(),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Section Heading
                  USectionHeading(
                    title: "Popular Products",
                    onPressed: () => Get.to(() => AllProductsScreen()),
                  ),
                  SizedBox(height: USizes.spaceBtwItems),

                  /// Grid View of Product Card
                  UGridLayout(
                    itemCount: 6,
                    itemBuilder: (BuildContext context, int index) {
                      return UProductCardVertical();
                    },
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
