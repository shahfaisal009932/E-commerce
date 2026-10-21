import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/commom/widgets/icons/circular_icon.dart';
import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/checkout.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/popups/animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    return Scaffold(
      /// ------------- [App Bar] -----------
      appBar: UAppBar(
        showBackArrow: true,
        title: Text("Cart", style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          UCircularIcon(
            icon: Iconsax.box_remove,
            onPressed: controller.clearCart,
          ),
        ],
      ),

      /// --------------- [Body] ------------
      body: Obx(() {
        final emptyWidget = UAnimationLoader(
          text: "Your cart is empty",
          animation: UImages.cartEmptyAnimation,
          showActionButton: true,
          actionText: "Continue Shopping",
          onActionPressed: Get.back,
        );
        if (controller.cartItems.isEmpty) {
          return emptyWidget;
        }
        return SingleChildScrollView(
          child: Padding(padding: UPadding.screenPadding, child: UCartItems()),
        );
      }),

      ///------------[BottomNevigationBar]-------------
      bottomNavigationBar: Obx(() {
        if (controller.cartItems.isEmpty) {
          return SizedBox();
        }
        return Padding(
          padding: const EdgeInsets.all(USizes.defaultSpace),
          child: UElevatedButton(
            onPressed: () => Get.to(() => CheckoutScreen()),
            child: Text(
              "Checkout \$${controller.totalCartPrice.value.toStringAsFixed(0)}",
            ),
          ),
        );
      }),
    );
  }
}
