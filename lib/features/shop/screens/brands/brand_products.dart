import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/brands/brand_card.dart';
import 'package:ecommerce_pro/commom/widgets/products/sortable_products.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text("Bata", style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              /// Brand
              UBrandCard(brand: BrandModel.empty(),),
              SizedBox(height: USizes.spaceBtwSections),

              /// Brand Products
              USortableProducts(),
            ],
          ),
        ),
      ),
    );
  }
}
