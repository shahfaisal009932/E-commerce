import 'package:ecommerce_pro/commom/widgets/icons/circular_icon.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class UProductQuantityWithAddRemove extends StatelessWidget {
  const UProductQuantityWithAddRemove({
    super.key,
    required this.quantity,
    this.add,
    this.remove,
  });

  final int quantity;
  final VoidCallback? add, remove;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        /// Decrement Button
        UCircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: USizes.iconSm,
          backgroundColor: dark ? UColors.darkerGrey : UColors.light,
          color: dark ? UColors.white : UColors.black,
          onPressed: remove,
        ),
        SizedBox(width: USizes.spaceBtwItems),

        /// Counter Text
        Text(
          quantity.toString(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        SizedBox(width: USizes.spaceBtwItems),

        /// Increment Count
        UCircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: USizes.iconSm,
          backgroundColor: UColors.primary,
          color: UColors.white,
          onPressed: add,
        ),
      ],
    );
  }
}
