import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/product_meta_deta.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/product_thumbnail_and_slider.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';

import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// -------------Body-----------------
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// -------------[Product Image with Slider]--------
            UProductThumbnailAndSlider(product: product),

            /// --------------[Product Details]---------
            Padding(
              padding: UPadding.screenPadding,
              child: Column(
                children: [
                  /// Price, Title, Stock And Brand
                  UProductMetaData(product: product),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Attributes
                  if (product.productType ==
                      ProductType.variable.toString()) ...[
                    UProductAttributes(product: product),
                    SizedBox(height: USizes.spaceBtwSections),
                  ],

                  /// Checkout Button
                  UElevatedButton(
                    onPressed: () => CartController.instance.checkout(product),
                    child: Text("Checkout"),
                  ),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Description
                  USectionHeading(
                    title: "Description",
                    showActionButton: false,
                  ),
                  SizedBox(height: USizes.spaceBtwItems),
                  ReadMoreText(
                    product.description ?? '',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: "show more",
                    trimExpandedText: "Show less",
                    moreStyle: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w800,
                    ),
                    lessStyle: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtwItems),
                ],
              ),
            ),
          ],
        ),
      ),

      /// -------------[Botton Navigation]---------------
      bottomNavigationBar: UBottomAddToCart(product: product),
    );
  }
}
