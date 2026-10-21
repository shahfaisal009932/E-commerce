import 'package:ecommerce_pro/commom/widgets/chips/choice_chip.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/commom/widgets/texts/product_price_text.dart';
import 'package:ecommerce_pro/commom/widgets/texts/product_title_text.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/shop/controllers/product/variation_controller.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class UProductAttributes extends StatelessWidget {
  const UProductAttributes({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final controller = Get.put(VariationController());
    return Obx(
      () => Column(
        children: [
          /// Selected attributes Pricing & Description
          if (controller.selectedVariation.value.id.isNotEmpty)
            URoundedContainer(
              padding: EdgeInsets.all(USizes.md),
              backgroundColor: dark ? UColors.darkerGrey : UColors.grey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title, Price & Stock
                  Row(
                    children: [
                      /// [Text] - Variation Heading
                      USectionHeading(
                        title: "Variation",
                        showActionButton: false,
                      ),
                      SizedBox(width: USizes.spaceBtwItems),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Price, Sale Price, Actual Price
                          Row(
                            children: [
                              /// [Text]  - Price
                              UProductTitleText(
                                title: "Price : ",
                                smallSize: true,
                              ),

                              /// Actual price
                              if (controller.selectedVariation.value.salePrice >
                                  0) ...[
                                Text(
                                  "${UTexts.currency}${controller.selectedVariation.value.price.toStringAsFixed(0)}",
                                  style: Theme.of(context).textTheme.titleSmall!
                                      .apply(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                ),
                                SizedBox(width: USizes.spaceBtwItems),
                              ],

                              /// Sale Price
                              UProductPriceText(
                                price: controller.getVariationPrice(),
                              ),
                            ],
                          ),

                          /// Stock Status
                          Row(
                            children: [
                              UProductTitleText(
                                title: "Stock : ",
                                smallSize: true,
                              ),
                              Text(
                                controller.variationStockStatus.value,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// Attribute Description
                  UProductTitleText(
                    title: controller.selectedVariation.value.description ?? '',
                    smallSize: true,
                  ),
                ],
              ),
            ),
          SizedBox(height: USizes.spaceBtwItems),

          /// Attributes - Colors
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: product.productAttributes!.map((attribute) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  USectionHeading(
                    title: attribute.name ?? '',
                    showActionButton: false,
                  ),
                  SizedBox(height: USizes.spaceBtwItems / 2),
                  Obx(
                    () => Wrap(
                      spacing: USizes.sm,
                      children: attribute.values!.map((attributeValue) {
                        bool isSelected =
                            controller.selectedAttributes[attribute.name] ==
                            attributeValue;
                        bool available = controller
                            .getAttributeAvailablityInVariation(
                              product.productVariations!,
                              attribute.name!,
                            )
                            .contains(attributeValue);
                        return UChoiceChip(
                          text: attributeValue,
                          selected: isSelected,
                          onSelected: available
                              ? (selected) {
                                  if (available && selected) {
                                    controller.onAttributeSelected(
                                      product,
                                      attribute.name,
                                      attributeValue,
                                    );
                                  }
                                }
                              : null,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
