import 'dart:convert';

import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/data/repositories/product/product_repository.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class FavouriteController extends GetxController {
  static FavouriteController instance = Get.find();

  /// variables
  RxMap<String, bool> favourites = <String, bool>{}.obs;
  final _storage = GetStorage(
    AuthenticationRepository.instance.currentUser!.uid,
  );

  @override
  void onInit() {
    initFavourite();
    super.onInit();
  }

  /// Load Favourites from local storage
  Future<void> initFavourite() async {
    String? encodeFavourites = _storage.read('favourites');
    if (encodeFavourites == null) return;
    Map<String, dynamic> storedFavourites =
        jsonDecode(encodeFavourites) as Map<String, dynamic>;
    favourites.assignAll(
      storedFavourites.map((key, value) => MapEntry(key, value as bool)),
    );
  }

  /// Function to add Or remove Product from Wishlist
  void toggleFavouriteProduct(String productId) {
    if (favourites.containsKey(productId)) {
      favourites.remove(productId);
      saveFavouritesToStorage();
      USnackBarHelpers.customToast(message: "Product removed from Wishlist");
    } else {
      favourites[productId] = true;
      saveFavouritesToStorage();
      USnackBarHelpers.customToast(message: "Product added to Wishlist");
    }
  }

  /// Function to Save favourites in Local
  void saveFavouritesToStorage() {
    String encodeFavourites = jsonEncode(favourites);
    _storage.write('favourites', encodeFavourites);
  }

  /// Check is  product available in favourite
  bool isFavourite(String productId) {
    return favourites[productId] ?? false;
  }

  /// get all favourite products
  Future<List<ProductModel>> getFavouriteProducts() async {
    final productIds = favourites.keys.toList();
    return await ProductRepository.instance.getFavouriteProducts(productIds);
  }
}
