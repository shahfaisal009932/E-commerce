import 'package:ecommerce_pro/data/repositories/product/product_repository.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  ///
  final _repository = Get.put(ProductRepository());

  RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  onInit() {
    getFeaturedProduct();
    super.onInit();
  }

  // Function to get all products
  Future<List<ProductModel>> getAllProducts() async {
    try {
      List<ProductModel> products = await _repository.fetchAllProducts();
      return products;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
      return [];
    }
  }

  // Function to get only 4 featured product
  Future<void> getFeaturedProduct() async {
    try {
      // start loading
      isLoading.value = true;

      // fetch featured products
      List<ProductModel> featuredProducts = await _repository
          .fetchFeaturedProducts();

      // assign products
      this.featuredProducts.assignAll(featuredProducts);
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Function to get all featured products
  Future<List<ProductModel>> getAllFeaturedProduct() async {
    try {
      // fetch featured products
      List<ProductModel> featuredProducts = await _repository
          .fetchAllFeaturedProducts();

      return featuredProducts;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
      return [];
    }
  }

  // Calculate sale Percentage
  String? calculateSalePercentage(double originalPrice, double? salePrice) {
    if (salePrice == null || salePrice <= 0.0) {
      return null;
    }
    if (originalPrice <= 0.0) {
      return null;
    }

    double percentage = ((originalPrice - salePrice) / originalPrice) * 100;
    return percentage.toStringAsFixed(1);
  }

  // get Product Price or Price range for variable product
  String getProductPrice(ProductModel product) {
    double smallestPrice = double.infinity;
    double largestPrice = 0.0;

    // if variation not exist, return the single price or sale price
    if (product.productType == ProductType.single.toString()) {
      return product.salePrice > 0
          ? product.salePrice.toString()
          : product.price.toString();
    } else {
      // calculate smallest & largest price among variation
      for (final variation in product.productVariations!) {
        double variationPrice = variation.salePrice > 0
            ? variation.salePrice
            : variation.price;
        if (variationPrice > largestPrice) {
          largestPrice = variationPrice;
        }
        if (variationPrice < smallestPrice) {
          smallestPrice = variationPrice;
        }
      }
      if (smallestPrice.isEqual(largestPrice)) {
        return largestPrice.toStringAsFixed(0);
      } else {
        return '${largestPrice.toStringAsFixed(0)} - ${UTexts.currency}${smallestPrice.toStringAsFixed(0)}';
      }
    }
  }

  // get product Stock status
  String getProductStockStatus(int stock) {
    return stock > 0 ? 'In Stock' : 'Out of Stock';
  }
}
