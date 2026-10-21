import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/commom/widgets/loaders/screen_partial_loading.dart';
import 'package:ecommerce_pro/commom/widgets/text_fields/promo_code.dart';
import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/checkout/checkout_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/promo_code/promo_code_controller.dart';
import 'package:ecommerce_pro/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:ecommerce_pro/utils/helper/pricing_calculator.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final promoCodeController = Get.put(PromoCodeController());
    final checkoutController = Get.put(CheckoutController());
    final cartController = CartController.instance;
    double subTotal = cartController.totalCartPrice.value;
    double totalPrice = UPricingCalculator.calculateTotalPrice(
      subTotal,
      'India',
    );

    return Obx(
      () => UPartialScreenLoading(
        isLoading: checkoutController.isPaymentProcessing.value,
        child: Scaffold(
          ///------------[App Bar]--------------
          appBar: UAppBar(
            showBackArrow: true,
            title: Text(
              "Order Review",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),

          /// --------------------[Body]-----------
          body: SingleChildScrollView(
            child: Padding(
              padding: UPadding.screenPadding,
              child: Column(
                children: [
                  /// List of Items
                  UCartItems(showAddRemoveButtons: false),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Promo code - TextField
                  UPromoCodeField(),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Billing Section
                  URoundedContainer(
                    showBorder: true,
                    padding: EdgeInsets.all(USizes.md),
                    backgroundColor: Colors.transparent,
                    child: Column(
                      children: [
                        /// Amount
                        UBillingAmountSection(),
                        SizedBox(height: USizes.spaceBtwItems),

                        /// Payment
                        UBillingPaymentSection(),
                        SizedBox(height: USizes.spaceBtwItems),

                        /// Address
                        UBillingAddressSection(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Obx(() {
            final promoCode = promoCodeController.appliedPromoCode.value;
            totalPrice = promoCodeController.calculatePriceAfterDiscount(
              promoCode,
              totalPrice,
            );

            return Padding(
              padding: EdgeInsets.all(USizes.defaultSpace),
              child: UElevatedButton(
                onPressed: subTotal > 0
                    ? () => checkoutController.checkout(totalPrice)
                    : () => USnackBarHelpers.errorSnackBar(
                        title: 'Empty Cart',
                        message: 'Add items in the cart',
                      ),
                child: Text(
                  "Checkout ${UTexts.currency}${totalPrice.toStringAsFixed(2)}",
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
