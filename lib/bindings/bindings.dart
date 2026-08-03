import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:get/instance_manager.dart';

class UBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
  }
}
