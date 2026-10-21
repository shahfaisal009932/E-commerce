import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/data/services/stripe_services.dart';
import 'package:ecommerce_pro/features/shop/controllers/order/order_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/promo_code/promo_code_controller.dart';
import 'package:ecommerce_pro/features/shop/models/payment_method_model.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/widgets/payment_tile.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => Get.find();

  /// Variables
  Rx<PaymentMethodModel> selectedPaymentMethod = PaymentMethodModel.empty().obs;
  final _orderController = Get.put(OrderController());
  final _stripeServices = Get.put(StripeServices());
  final isPaymentProcessing = false.obs;

  @override
  void onInit() {
    super.onInit();
    selectedPaymentMethod.value = PaymentMethodModel(
      name: 'Cash on Delivery',
      image: UImages.codIcon,
      paymentMethod: PaymentMethods.cashOnDelivery,
    );
  }

  /// Function to open bottom sheet to select payment method
  Future<void> selectPaymentMethod(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      // isScrollControlled: true,
      // backgroundColor: Colors.transparent,
      builder: (context) => SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(USizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              USectionHeading(title: 'Payment Method', showActionButton: false),
              SizedBox(height: USizes.spaceBtwSections),
              UPaymentTile(
                paymentMethod: PaymentMethodModel(
                  name: 'Cash on Delivery',
                  image: UImages.codIcon,
                  paymentMethod: PaymentMethods.cashOnDelivery,
                ),
              ),
              SizedBox(height: USizes.spaceBtwItems / 2),
              UPaymentTile(
                paymentMethod: PaymentMethodModel(
                  name: 'Paypal',
                  image: UImages.paypal,
                  paymentMethod: PaymentMethods.paypal,
                ),
              ),
              SizedBox(height: USizes.spaceBtwItems / 2),
              UPaymentTile(
                paymentMethod: PaymentMethodModel(
                  name: 'Credit/Dabit Card',
                  image: UImages.creditCard,
                  paymentMethod: PaymentMethods.creditCard,
                ),
              ),
              SizedBox(height: USizes.spaceBtwItems / 2),
            ],
          ),
        ),
      ),
    );
  }

  /// Function to check out the cart items
  Future<void> checkout(double totalAmount) async {
    try {
      // start loading
      isPaymentProcessing.value = true;
      PaymentMethods paymentMethod = selectedPaymentMethod.value.paymentMethod;

      switch (paymentMethod) {
        case PaymentMethods.creditCard:
          await _stripeServices.initPaymentSheet(
            'USD',
            (totalAmount * 100).round(),
          );
          await _stripeServices.showPaymentSheet();

        case PaymentMethods.cashOnDelivery:
          break;
        default:
          throw 'Payment method is not supported';
      }

      // stop loading
      isPaymentProcessing.value = false;

      // process order
      await _orderController.processOrder(totalAmount);

      // decrease no of promo codes
      await PromoCodeController.instance.decreaseNoOfPromoCode();

      // Add user to promo code
      await PromoCodeController.instance.addUserToPromoCode();
    } catch (e) {
      isPaymentProcessing.value = false;
      USnackBarHelpers.errorSnackBar(title: 'Error!', message: e.toString());
    }
  }
}
