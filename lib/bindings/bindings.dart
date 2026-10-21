import 'package:ecommerce_pro/features/personalization/controllers/address_controller.dart';

import 'package:ecommerce_pro/features/shop/controllers/product/variation_controller.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:get/instance_manager.dart';

class UBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(VariationController());
    Get.put(AddressController());
  }
}
