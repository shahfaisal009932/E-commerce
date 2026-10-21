import 'package:ecommerce_pro/commom/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_pro/commom/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_pro/features/shop/controllers/product/all_products_controller.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:iconsax/iconsax.dart';

class USortableProducts extends StatelessWidget {
  const USortableProducts({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());
    controller.assignProducts(products);
    return Column(
      children: [
        /// Filter Field
        DropdownButtonFormField(
          initialValue: controller.selectedSortOption.value,
          decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value) => controller.sortProducts(value!),
          items: ["Name", "Lower Price", "Higher Price", "Sale", "Newest"].map((
            filter,
          ) {
            return DropdownMenuItem(value: filter, child: Text(filter));
          }).toList(),
        ),
        SizedBox(height: USizes.spaceBtwSections),

        /// Product
        Obx(
          () => UGridLayout(
            itemCount: controller.products.length,
            itemBuilder: (context, index) =>
                UProductCardVertical(product: controller.products[index]),
          ),
        ),
      ],
    );
  }
}
