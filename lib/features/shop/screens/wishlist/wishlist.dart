import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/icons/circular_icon.dart';
import 'package:ecommerce_pro/commom/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_pro/commom/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_pro/navigation_menu.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import 'package:iconsax/iconsax.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// AppBar
      appBar: UAppBar(
        title: Text(
          "Wishlist",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          UCircularIcon(
            icon: Iconsax.add,
            onPressed: () =>
                NavigationController.instance.selectedIndex.value = 0,
          ),
        ],
      ),

      /// Body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(USizes.defaultSpace),
          child: UGridLayout(
            itemCount: 10,
            itemBuilder: (context, index) {
              return UProductCardVertical();
            },
          ),
        ),
      ),
    );
  }
}
