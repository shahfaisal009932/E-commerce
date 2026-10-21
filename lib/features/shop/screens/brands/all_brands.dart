import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/brands/brand_card.dart';
import 'package:ecommerce_pro/commom/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/brand/brand_controller.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/features/shop/screens/brands/brand_products.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text("Brand", style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              USectionHeading(title: "Brands", showActionButton: false),
              SizedBox(height: USizes.spaceBtwItems),

              /// List of Brand
              Obx(() {
                /// [Loading State]
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }

                /// [Empty State]
                if (controller.allBrands.isEmpty) {
                  return Center(child: Text("Brands Not Found!"));
                }

                /// [DataFound State]
                return UGridLayout(
                  itemCount: controller.allBrands.length,
                  itemBuilder: (context, index) {
                    BrandModel brand = controller.allBrands[index];
                    return UBrandCard(
                      onTap: () => Get.to(() => BrandProductsScreen(title: brand.name, brand: brand)),
                      brand: brand,
                    );
                  },
                  mainAxixExtent: 80,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
