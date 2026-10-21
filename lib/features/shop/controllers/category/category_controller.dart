import 'package:ecommerce_pro/data/repositories/category/category_repository.dart';
import 'package:ecommerce_pro/data/repositories/product/product_repository.dart';
import 'package:ecommerce_pro/features/shop/models/category_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  /// Variables
  final _repository = Get.put(CategoryRepository());
  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;
  RxBool isCategoriesLoading = false.obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  /// Function to get all categories & featured categories from firebase
  Future<void> fetchCategories() async {
    try {
      // Start Loading
      isCategoriesLoading.value = true;

      // fetch categories
      List<CategoryModel> categories = await _repository.getAllCategories();
      allCategories.assignAll(categories);

      // get featured categories
      featuredCategories.assignAll(
        categories.where(
          (category) =>
              category.isFeatured == true && category.parentId.isEmpty,
        ),
      );
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    } finally {
      isCategoriesLoading.value = false;
    }
  }

  /// Get Category Products
  Future<List<ProductModel>> getCategoryProducts({
    required String categoryId,
    int limit = 4,
  }) async {
    try {
      final products = ProductRepository.instance.getProductsForCategory(
        categoryId: categoryId,
        limit: limit,
      );
      return products;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed!", message: e.toString());
      return [];
    }
  }

  /// Get sub category of selected category
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final subCategories = await _repository.getSubCategories(categoryId);
      return subCategories;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed", message: e.toString());
      return [];
    }
  }
}
