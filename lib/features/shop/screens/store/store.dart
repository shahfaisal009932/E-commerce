import 'package:ecommerce_pro/commom/widgets/appbar/tabbar.dart';
import 'package:ecommerce_pro/commom/widgets/brands/brand_card.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/brands_shimmer.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/brand/brand_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/category/category_controller.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/features/shop/screens/brands/all_brands.dart';
import 'package:ecommerce_pro/features/shop/screens/brands/brand_products.dart';
import 'package:ecommerce_pro/features/shop/screens/store/widgets/category_tab.dart';
import 'package:ecommerce_pro/features/shop/screens/store/widgets/store_primary_header.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    final brandController = Get.put(BrandController());
    return DefaultTabController(
      length: controller.featuredCategories.length,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScroller) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                expandedHeight: 330,
                pinned: true,
                floating: false,

                flexibleSpace: SingleChildScrollView(
                  child: Column(
                    children: [
                      /// Primary Header
                      UStorePrimaryHeader(),
                      SizedBox(height: USizes.spaceBtwItems - 5),

                      /// Brands List
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: USizes.defaultSpace,
                        ),
                        child: Column(
                          children: [
                            /// Brands Heading
                            USectionHeading(
                              title: "Brands",
                              onPressed: () => Get.to(() => BrandScreen()),
                            ),

                            /// Brand Card
                            SizedBox(
                              height: USizes.brandCardHeight,
                              child: Obx(() {
                                /// [Loading State]
                                if (brandController.isLoading.value) {
                                  return UBrandsShimmer();
                                }

                                /// [Empty State]
                                if (brandController.featuredBrands.isEmpty) {
                                  return Text("Brands Not Found");
                                }

                                /// [DataFound State]
                                return ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      SizedBox(width: USizes.spaceBtwItems),
                                  shrinkWrap: true,
                                  itemCount:
                                      brandController.featuredBrands.length,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (context, index) {
                                    BrandModel brand =
                                        brandController.featuredBrands[index];
                                    return SizedBox(
                                      width: USizes.brandCardWidth,
                                      child: UBrandCard(
                                        brand: brand,
                                        onTap: () => Get.to(
                                          () => BrandProductsScreen(
                                            title: brand.name,
                                            brand: brand,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                bottom: UTabBar(
                  tabs: controller.featuredCategories
                      .map((category) => Tab(child: Text(category.name)))
                      .toList(),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: controller.featuredCategories
                .map((category) => UCategoryTab(category: category))
                .toList(),
          ),
        ),
      ),
    );
  }
}
