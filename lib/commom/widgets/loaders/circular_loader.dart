import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UCircularLoader extends StatelessWidget {
  const UCircularLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(USizes.lg),
      decoration: BoxDecoration(color: UColors.primary, shape: BoxShape.circle),
      child: CircularProgressIndicator(color: UColors.white),
    );
  }
}
