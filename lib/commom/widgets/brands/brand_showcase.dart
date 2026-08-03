import 'package:ecommerce_pro/commom/widgets/brands/brand_card.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';

class UBrandShowCase extends StatelessWidget {
  const UBrandShowCase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return URoundedContainer(
      showBorder: true,
      borderColor: UColors.darkGrey,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.all(USizes.md),
      margin: EdgeInsets.only(bottom: USizes.spaceBtwItems),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Brand with product count
          UBrandCard(showBorder: false, brand: BrandModel.empty(),),

          Row(
            children: images
                .map((image) => buildBrandImage(dark, image))
                .toList(),
          ),
        ],
      ),
    );
  }
}

Widget buildBrandImage(bool dark, String image) {
  return Expanded(
    child: URoundedContainer(
      height: 100,
      margin: EdgeInsets.only(right: USizes.sm),
      padding: EdgeInsets.all(USizes.md),
      backgroundColor: dark ? UColors.darkGrey : UColors.light,
      child: Image(image: AssetImage(image), fit: BoxFit.contain),
    ),
  );
}
