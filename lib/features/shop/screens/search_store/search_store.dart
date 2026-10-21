import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_pro/commom/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_pro/features/shop/controllers/product/product_controller.dart';
import 'package:ecommerce_pro/features/shop/screens/search_store/widgets/search_store_brands.dart';
import 'package:ecommerce_pro/features/shop/screens/search_store/widgets/search_store_categories.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SearchStoreScreen extends StatelessWidget {
  const SearchStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    RxString searchText = ''.obs;
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          "Search",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              /// Search Field
              Hero(
                tag: 'search_animation',
                child: Material(
                  color: Colors.transparent,
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.search_normal),
                      hintText: 'Search in Store',
                    ),
                    onChanged: (value) => searchText.value = value,
                  ),
                ),
              ),
              SizedBox(height: USizes.spaceBtwSections),

              Obx(() {
                if (searchText.value.isEmpty) {
                  return Column(
                    children: [
                      /// Brands
                      SearchStoreBrands(),
                      SizedBox(height: USizes.spaceBtwSections),

                      /// Categories
                      SearchStoreCategories(),
                    ],
                  );
                }
                return FutureBuilder(
                  future: ProductController.instance.getAllProducts(),
                  builder: (context, snapshot) {
                    /// Handle State
                    final widget = UCloudHelperFunctions.checkMultiRecordState(
                      snapshot: snapshot,
                    );

                    if (widget != null) return widget;

                    /// Success State
                    final products = snapshot.data!;

                    /// Filter Data
                    final filteredProducts = products
                        .where(
                          (product) => product.title.toLowerCase().contains(
                            searchText.value.toLowerCase(),
                          ),
                        )
                        .toList();
                    if (filteredProducts.isEmpty) {
                      return Text('No Products found');
                    }

                    return UGridLayout(
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return UProductCardVertical(product: product);
                      },
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
