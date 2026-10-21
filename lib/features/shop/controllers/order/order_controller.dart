import 'package:ecommerce_pro/commom/widgets/screens/success_screen.dart';
import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/data/repositories/order/order_repository.dart';
import 'package:ecommerce_pro/features/personalization/controllers/address_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/controllers/checkout/checkout_controller.dart';
import 'package:ecommerce_pro/features/shop/models/order_model.dart';
import 'package:ecommerce_pro/navigation_menu.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  /// Variables
  final cartController = CartController.instance;
  final addressController = AddressController.instance;
  final _repository = Get.put(OrderRepository());

  /// Process Order
  Future<void> processOrder(double totalAmount) async {
    try {
      // start Loading
      UFullScreenLoader.openLoadingDialog('Processing Order...', '');

      // check user existance
      String userId = AuthenticationRepository.instance.currentUser!.uid;
      if (userId.isEmpty) return;

      // check address exist or not
      if (AddressController.instance.selectedAddress.value.id.isEmpty) {
        USnackBarHelpers.warningSnackBar(
          title: 'Address not selected',
          message: 'Please select address',
        );
        return;
      }

      // create order Model
      OrderModel order = OrderModel(
        id: UniqueKey().toString(),
        status: OrderStatus.pending,
        items: cartController.cartItems.toList(),
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        userId: userId,
        paymentMethod:
            CheckoutController.instance.selectedPaymentMethod.value.name,
        address: addressController.selectedAddress.value,
        deliveryDate: DateTime.now().add(Duration(days: 7)),
      );

      await _repository.saveOrder(order);
      cartController.clearCart();

      // show success screen
      Get.to(
        () => SuccessScreen(
          title: 'Payment Success!',
          subTitle: 'Your item will be shipped soon!',
          image: UImages.successfulPaymentIcon,
          onTap: () => Get.offAll(() => NavigationMenu()),
        ),
      );
    } catch (e) {
      USnackBarHelpers.errorSnackBar(
        title: 'Order Failed',
        message: e.toString(),
      );
    }
  }

  /// Fetch Order
  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final orders = await _repository.fetchUserOrders();
      return orders;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
      return [];
    }
  }
}
