import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/promo_code/promo_code_controller.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:ecommerce_pro/utils/helper/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class UBillingAmountSection extends StatelessWidget {
  const UBillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final subTotal = cartController.totalCartPrice.value;
    final promoCodeController = PromoCodeController.instance;
    return Column(
      children: [
        /// Subtotal
        Row(
          children: [
            Expanded(
              child: Text(
                "Subtotal",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text(
              '${UTexts.currency}${subTotal.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Shipping Fee
        Row(
          children: [
            Expanded(
              child: Text(
                "Shipping Fee",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text(
              '${UTexts.currency}${UPricingCalculator.calculateShippingCost(subTotal, 'India')}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Tax Fee
        Row(
          children: [
            Expanded(
              child: Text(
                "Tax Fee",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text(
              '${UTexts.currency}${UPricingCalculator.calculateTax(subTotal, 'India')}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Order Total
        Row(
          children: [
            Expanded(
              child: Text(
                "Order Total",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Obx(() {
              double totalPrice = UPricingCalculator.calculateTotalPrice(
                subTotal,
                'India',
              );
              final promoCode = promoCodeController.appliedPromoCode.value;
              totalPrice = promoCodeController.calculatePriceAfterDiscount(
                promoCode,
                totalPrice,
              );
              return Text(
                '${UTexts.currency}${totalPrice.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium,
              );
            }),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Discount Price if promo code Applied
        Obx(() {
          final promoCode = promoCodeController.appliedPromoCode.value;
          if (promoCode.id.isEmpty) return SizedBox();

          return Row(
            children: [
              Expanded(
                child: Text(
                  "Discount",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.apply(color: UColors.success),
                ),
              ),
              Text(
                promoCodeController.getDiscountPrice(),
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.apply(color: UColors.success),
              ),
            ],
          );
        }),
      ],
    );
  }
}
