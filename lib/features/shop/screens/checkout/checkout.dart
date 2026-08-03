import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/commom/widgets/screens/success_screen.dart';
import 'package:ecommerce_pro/commom/widgets/text_fields/promo_code.dart';
import 'package:ecommerce_pro/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:ecommerce_pro/navigation_menu.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(USizes.defaultSpace),
        child: UElevatedButton(
          onPressed: () => Get.to(
            () => SuccessScreen(
              title: 'Payment Success!',
              subTitle: 'Your item will be shipped soon!',
              image: UImages.successfulPaymentIcon,
              onTap: () => Get.offAll(() => NavigationMenu()),
            ),
          ),
          child: Text("Checkout \$23456"),
        ),
      ),
    );
  }
}
