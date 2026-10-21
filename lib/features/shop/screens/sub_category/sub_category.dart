import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/products/product_cards/product_card_horizontal.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/horizontal_product_shimmer.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/category/category_controller.dart';
import 'package:ecommerce_pro/features/shop/models/category_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/features/shop/screens/all_products/all_products.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key, required this.category});
  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          category.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: FutureBuilder(
            future: controller.getSubCategories(category.id),
            builder: (context, snapshot) {
              const loader = UHorizontalProductShimmer();
              final widget = UCloudHelperFunctions.checkMultiRecordState(
                snapshot: snapshot,
                loader: loader,
              );
              if (widget != null) return widget;

              List<CategoryModel> subCategories = snapshot.data!;
              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: subCategories.length,
                itemBuilder: (context, index) {
                  CategoryModel subCategory = subCategories[index];

                  // Fetch Products for subCategory
                  return FutureBuilder(
                    future: controller.getCategoryProducts(
                      categoryId: subCategory.id,
                    ),
                    builder: (context, snapshot) {
                      final widget =
                          UCloudHelperFunctions.checkMultiRecordState(
                            snapshot: snapshot,
                            loader: loader,
                          );
                      if (widget != null) return widget;

                      List<ProductModel> products = snapshot.data!;
                      return Column(
                        children: [
                          /// Sub Category
                          USectionHeading(
                            title: subCategory.name,
                            onPressed: () => Get.to(
                              () => AllProductsScreen(
                                title: subCategory.name,
                                futureMethod: controller.getCategoryProducts(
                                  categoryId: category.id,
                                  limit: -1,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: USizes.spaceBtwItems / 2),

                          /// Horizontal Product Card
                          SizedBox(
                            height: 120,
                            child: ListView.separated(
                              separatorBuilder: (context, index) =>
                                  SizedBox(width: USizes.spaceBtwItems / 2),
                              scrollDirection: Axis.horizontal,
                              itemCount: products.length,
                              itemBuilder: (context, index) {
                                ProductModel product = products[index];
                                return UProductCardHorizontal(product: product);
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
