import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/products/cart/cart_counter_icon.dart';
import 'package:ecommerce_pro/commom/widgets/text_fields/search_bar.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/primary_header_container.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UStorePrimaryHeader extends StatelessWidget {
  const UStorePrimaryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// Total Height + 20
        // SizedBox(height: USizes.storePrimaryHeaderHeight + 10),

        /// Primary Header Container
        UPrimaryHeaderContainer(
          height: USizes.storePrimaryHeaderHeight - 15,
          child: UAppBar(
            title: Text(
              "Store",
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.apply(color: UColors.white),
            ),
            actions: [UCartCounterIcon()],
          ),
        ),

        /// Search Bar
        USearchBar(),
      ],
    );
  }
}
