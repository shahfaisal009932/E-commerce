import 'package:ecommerce_pro/commom/widgets/products/cart/product_quantity_with_add_remove.dart';
import 'package:ecommerce_pro/commom/widgets/texts/product_price_text.dart';
import 'package:ecommerce_pro/features/shop/screens/cart/widgets/cart_item.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UCartItems extends StatelessWidget {
  const UCartItems({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 2,
      separatorBuilder: (context, index) =>
          SizedBox(height: USizes.spaceBtwSections),
      itemBuilder: (context, index) {
        return Column(
          children: [
            /// Cart Item
            UCartItem(),
            if (showAddRemoveButtons) SizedBox(height: USizes.spaceBtwItems),

            /// Price, Counter Button
            if (showAddRemoveButtons)
              Row(
                children: [
                  /// Extra Space
                  SizedBox(width: 70.0),

                  /// Quantity Buttons
                  UProductQuantityWithAddRemove(),
                  Spacer(),

                  /// Product Price
                  UProductPriceText(price: "321"),
                ],
              ),
          ],
        );
      },
    );
  }
}
