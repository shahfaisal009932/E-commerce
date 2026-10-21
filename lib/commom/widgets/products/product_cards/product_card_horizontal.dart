import 'package:ecommerce_pro/commom/widgets/button/add_to_cart_button.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/commom/widgets/images/rounded_image.dart';
import 'package:ecommerce_pro/commom/widgets/products/favourite/favourite_icon.dart';
import 'package:ecommerce_pro/commom/widgets/texts/brand_title_with_verify_icon.dart';
import 'package:ecommerce_pro/commom/widgets/texts/product_price_text.dart';
import 'package:ecommerce_pro/commom/widgets/texts/product_title_text.dart';
import 'package:ecommerce_pro/features/shop/controllers/product/product_controller.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/product_details.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class UProductCardHorizontal extends StatelessWidget {
  const UProductCardHorizontal({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final controller = ProductController.instance;
    String? salePercentage = controller.calculateSalePercentage(
      product.price,
      product.salePrice,
    );
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(product: product)),

      child: Container(
        width: 310,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(USizes.productImageRadius),
          color: dark ? UColors.darkerGrey : UColors.light,
        ),
        child: Row(
          children: [
            /// Left Portion
            URoundedContainer(
              height: 120,
              padding: EdgeInsets.all(USizes.sm),
              backgroundColor: dark ? UColors.dark : UColors.light,
              child: Stack(
                children: [
                  /// Thumbnail
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: URoundedImage(
                      imageUrl: product.thumbnail,
                      isNetworkImage: true,
                    ),
                  ),

                  /// Discount Tag
                  if (salePercentage != null)
                    Positioned(
                      top: 12.0,
                      child: URoundedContainer(
                        radius: USizes.md,
                        backgroundColor: UColors.yellow.withValues(alpha: 0.8),
                        padding: EdgeInsets.symmetric(
                          horizontal: USizes.sm,
                          vertical: USizes.xs,
                        ),
                        child: Text(
                          "$salePercentage%",
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge!.apply(color: UColors.black),
                        ),
                      ),
                    ),

                  /// Fovourite Button
                  Positioned(
                    right: 0,
                    top: 0,
                    child: UFavouriteIcon(productId: product.id),
                  ),
                ],
              ),
            ),

            /// Right Portion
            SizedBox(
              width: 170.0,
              child: Padding(
                padding: const EdgeInsets.only(left: USizes.sm, top: USizes.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Product Title
                        UProductTitleText(
                          title: product.title,
                          smallSize: true,
                        ),
                        SizedBox(height: USizes.spaceBtwItems / 2),

                        /// Product Brand
                        UBrandTitleWithVerifyIcon(title: product.brand!.name),
                      ],
                    ),
                    Spacer(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // product price
                        Flexible(
                          child: UProductPriceText(
                            price: controller.getProductPrice(product),
                          ),
                        ),

                        // Add button
                        ProductAddToCartButton(product: product),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
