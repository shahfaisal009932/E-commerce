import 'package:ecommerce_pro/commom/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_pro/commom/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/vertical_product_shimmer.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/category/category_controller.dart';
import 'package:ecommerce_pro/features/shop/models/category_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/features/shop/screens/all_products/all_products.dart';
import 'package:ecommerce_pro/features/shop/screens/store/widgets/category_brands.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class UCategoryTab extends StatelessWidget {
  const UCategoryTab({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
          child: Column(
            children: [
              CategoryBrands(category: category),
              SizedBox(height: USizes.spaceBtwItems / 2),

              /// You might like Section Heading
              USectionHeading(
                title: "You might like",
                onPressed: () => Get.to(
                  () => AllProductsScreen(
                    title: category.name,
                    futureMethod: controller.getCategoryProducts(
                      categoryId: category.id,
                      limit: -1,
                    ),
                  ),
                ),
              ),

              /// Grid Layout Products
              FutureBuilder(
                future: controller.getCategoryProducts(categoryId: category.id),
                builder: (context, snapshot) {
                  const loader = UVerticalProductShimmer(itemCount: 4);
                  final widget = UCloudHelperFunctions.checkMultiRecordState(
                    snapshot: snapshot,
                    loader: loader,
                  );
                  if (widget != null) return widget;

                  List<ProductModel> products = snapshot.data!;
                  return UGridLayout(
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return UProductCardVertical(product: product);
                    },
                  );
                },
              ),
              SizedBox(height: USizes.spaceBtwSections / 2),
            ],
          ),
        ),
      ],
    );
  }
}
