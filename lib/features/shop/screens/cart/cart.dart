import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/checkout.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// ------------- [App Bar] -----------
      appBar: UAppBar(
        showBackArrow: true,
        title: Text("Cart", style: Theme.of(context).textTheme.headlineMedium),
      ),

      /// --------------- [Body] ------------
      body: Padding(padding: UPadding.screenPadding, child: UCartItems()),

      ///------------[BottomNevigationBar]-------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(USizes.defaultSpace),
        child: UElevatedButton(
          onPressed: () => Get.to(() => CheckoutScreen()),
          child: Text("Checkout \$24537"),
        ),
      ),
    );
  }
}
