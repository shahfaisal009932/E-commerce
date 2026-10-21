

import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/models/cart_item_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/features/shop/screens/product_details/product_details.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';

class ProductAddToCartButton extends StatelessWidget {
  const ProductAddToCartButton({super.key, required this.product});

  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CartController());
    return InkWell(
      onTap: () {
        if (product.productType == ProductType.single.toString()) {
          CartItemModel cartItem = controller.convertToCartItem(product, 1);
          controller.addOneToCart(cartItem);
        } else {
          Get.to(() => ProductDetailsScreen(product: product));
        }
      },
      child: Obx(() {
        int productQuantityInCart = controller.getProductQuantityInCart(
          product.id,
        );
        return Container(
          width: USizes.iconLg * 1.2,
          height: USizes.iconLg * 1.2,
          decoration: BoxDecoration(
            color: productQuantityInCart > 0
                ? UColors.darkerGrey
                : UColors.primary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(USizes.cardRadiusMd),
              bottomRight: Radius.circular(USizes.productImageRadius),
            ),
          ),
          child: Center(
            child: productQuantityInCart > 0
                ? Text(
                    productQuantityInCart.toString(),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge!.apply(color: UColors.white),
                  )
                : Icon(Iconsax.add, color: UColors.white),
          ),
        );
      }),
    );
  }
}
