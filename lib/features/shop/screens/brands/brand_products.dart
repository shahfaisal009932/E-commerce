import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/brands/brand_card.dart';
import 'package:ecommerce_pro/commom/widgets/products/sortable_products.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/vertical_product_shimmer.dart';
import 'package:ecommerce_pro/features/shop/controllers/brand/brand_controller.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:flutter/material.dart';

class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({
    super.key,
    required this.title,
    required this.brand,
  });
  final String title;
  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              /// Brand
              UBrandCard(brand: brand),
              SizedBox(height: USizes.spaceBtwSections),

              /// Brand Products
              FutureBuilder(
                future: controller.getBrandProducts(brand.id),
                builder: (context, snapshot) {
                  const loader = UVerticalProductShimmer();
                  Widget? widget = UCloudHelperFunctions.checkMultiRecordState(
                    snapshot: snapshot,
                    loader: loader,
                  );
                  if (widget != null) return widget;

                  List<ProductModel> products = snapshot.data!;

                  return USortableProducts(products: products);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
