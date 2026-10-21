import 'package:ecommerce_pro/data/repositories/brand/brand_repository.dart';
import 'package:ecommerce_pro/data/repositories/product/product_repository.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

class BrandController extends GetxController {
  static BrandController get instance => Get.find();

  /// Variables
  final _repository = Get.put(BrandRepository());
  RxList<BrandModel> allBrands = <BrandModel>[].obs;
  RxList<BrandModel> featuredBrands = <BrandModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    getBrand();
    super.onInit();
  }

  /// Get All Brands And Featured Brands
  Future<void> getBrand() async {
    try {
      // start loading
      isLoading.value = true;
      List<BrandModel> allBrands = await _repository.fetchBrands();

      this.allBrands.assignAll(allBrands);
      featuredBrands.assignAll(
        allBrands.where((brand) => brand.isFeatured ?? false).toList(),
      );
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed!", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Get Brand Products
  Future<List<ProductModel>> getBrandProducts(
    String brandId, {
    int limit = -1,
  }) async {
    try {
      // ignore: non_constant_identifier_names
      List<ProductModel> Products = await ProductRepository.instance
          .getProductsForBrand(brandId: brandId, limit: limit);
      return Products;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed!", message: e.toString());
      return [];
    }
  }

  Future<List<BrandModel>> getBrandsForCategory(String categoryId) async {
    try {
      final brands = await _repository.fetchBrandsForCategory(categoryId);
      return brands;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed!", message: e.toString());
      return [];
    }
  }
}
