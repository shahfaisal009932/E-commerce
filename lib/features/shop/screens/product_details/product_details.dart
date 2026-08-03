import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/product_meta_deta.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/widgets/product_thumbnail_and_slider.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';

import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// -------------Body-----------------
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// -------------[Product Image with Slider]--------
            UProductThumbnailAndSlider(),

            /// --------------[Product Details]---------
            Padding(
              padding: UPadding.screenPadding,
              child: Column(
                children: [
                  /// Price, Title, Stock And Brand
                  UProductMetaData(),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Attributes
                  UProductAttributes(),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Checkout Button
                  UElevatedButton(onPressed: () {}, child: Text("Checkout")),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Description
                  USectionHeading(
                    title: "Description",
                    showActionButton: false,
                  ),
                  SizedBox(height: USizes.spaceBtwItems),
                  ReadMoreText(
                    "This is a product of iPhone 14 with 512 GB, That is launched on May 2023, that is cheap as compare to other model of iPhone,Multiple colors And Storage capacity are available as like Colors- White, Black, Blue, Green, Pink,etc, & Storage- 128GB, 512GB  ",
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
      bottomNavigationBar: UBottomAddToCart(),
    );
  }
}
