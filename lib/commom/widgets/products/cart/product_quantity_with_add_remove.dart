import 'package:ecommerce_pro/commom/widgets/icons/circular_icon.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class UProductQuantityWithAddRemove extends StatelessWidget {
  const UProductQuantityWithAddRemove({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        /// Increment Button
        UCircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: USizes.iconSm,
          backgroundColor: dark ? UColors.darkerGrey : UColors.light,
          color: dark ? UColors.white : UColors.black,
        ),
        SizedBox(width: USizes.spaceBtwItems),

        /// Counter Text
        Text("2", style: Theme.of(context).textTheme.titleMedium),
        SizedBox(width: USizes.spaceBtwItems),

        /// Decrement Count
        UCircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: USizes.iconSm,
          backgroundColor: UColors.primary,
          color: UColors.white,
        ),
      ],
    );
  }
}
