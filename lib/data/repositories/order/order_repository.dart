import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/features/shop/models/order_model.dart';
import 'package:ecommerce_pro/utils/constants/keys.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OrderRepository extends GetxController {
  static OrderRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// [Save] Save user order
  Future<void> saveOrder(OrderModel order) async {
    try {
      await _db
          .collection(UKeys.userCollection)
          .doc(order.userId)
          .collection(UKeys.ordersCollection)
          .add(order.toJson());
    } catch (e) {
      throw 'Something went wrong while saving order info';
    }
  }

  /// [Fetch] -Fetch user order
  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final userId = AuthenticationRepository.instance.currentUser!.uid;
      if (userId.isEmpty) throw 'Unable to find user info';

      final query = await _db
          .collection(UKeys.userCollection)
          .doc(userId)
          .collection(UKeys.ordersCollection)
          .get();

      if (query.docs.isNotEmpty) {
        List<OrderModel> orders = query.docs
            .map((doc) => OrderModel.fromSnapshot(doc))
            .toList();
        return orders;
      }
      return [];
    } catch (e) {
      throw 'Something went wrong while order info';
    }
  }
}
