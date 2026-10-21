import 'package:ecommerce_pro/commom/style/shadow.dart';
import 'package:ecommerce_pro/features/shop/screens/search_store/search_store.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class USearchBar extends StatelessWidget {
  const USearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = UHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: 10,
      left: USizes.spaceBtwSections,
      right: USizes.spaceBtwSections,
      child: GestureDetector(
        onTap: () => Get.to(() => SearchStoreScreen()),
        child: Hero(
          tag: 'search_animation',
          child: Container(
            height: USizes.searchBarHeight,
            padding: EdgeInsets.symmetric(horizontal: USizes.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(USizes.borderRadiusLg),
              color: dark ? UColors.dark : UColors.light,
              boxShadow: UShadow.searchBarShadow,
            ),
            child: Row(
              children: [
                /// Search Icon
                Icon(Iconsax.search_normal, color: UColors.darkGrey),
                SizedBox(width: USizes.spaceBtwItems),
          
                /// Search Bar Title
                Text(
                  UTexts.searchBarTitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
