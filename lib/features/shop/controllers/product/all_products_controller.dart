import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_pro/data/repositories/product/product_repository.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class AllProductsController extends GetxController {
  static AllProductsController get instance => Get.find();

  final _repository = ProductRepository.instance;
  final RxString selectedSortOption = 'Name'.obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;

  // Fetch products based on the provided query
  Future<List<ProductModel>> fetchProductsByQuery(Query? query) async {
    try {
      if (query == null) return [];
      final List<ProductModel> products = await _repository
          .fetchProductsByQuery(query);

      return products;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed", message: e.toString());
      return [];
    }
  }

  /// Function to sort products based on the selected sort option
  void sortProducts(String sortOption) {
    selectedSortOption.value = sortOption;

    switch (sortOption) {
      case "Name":
        products.sort((a, b) => a.title.compareTo(b.title));
        break;
      case "Lower Price":
        products.sort((a, b) => a.price.compareTo(b.price));
        break;
      case "Higher Price":
        products.sort((a, b) => b.price.compareTo(a.price));
        break;
      case "Newest":
        products.sort((a, b) => b.date!.compareTo(a.date!));
        break;
      case "Sale":
        products.sort((a, b) {
          if (b.salePrice > 0){
            return b.salePrice.compareTo(a.salePrice);
          } else if (a.salePrice > 0) {
            return -1;
          } else {
            return 1;
          }
        });
        break;
      default:
        break;
    }
  }

  /// Function to assign products
  // ignore: non_constant_identifier_names
  void assignProducts(List<ProductModel> Products) {
    products.assignAll(Products);
    sortProducts('Name');
  }
}
