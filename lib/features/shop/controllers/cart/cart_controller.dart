import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/features/shop/controllers/product/variation_controller.dart';
import 'package:ecommerce_pro/features/shop/models/cart_item_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/features/shop/models/product_variation_model.dart';
import 'package:ecommerce_pro/features/shop/screens/checkout/checkout.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/keys.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  // Variables
  final _storage = GetStorage(
    AuthenticationRepository.instance.currentUser!.uid,
  );
  RxInt noOfCartItems = 0.obs;
  RxDouble totalCartPrice = 0.0.obs;
  RxInt productQuantityInCart = 0.obs;
  RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final variationController = VariationController.instance;

  // @override
  // oninit() {
  //   loadCartItems();
  //   super.onInit();
  // }
  CartController() {
    loadCartItems();
  }

  /// Load cart items from local storage
  void loadCartItems() {
    List<dynamic>? cartItemsList = _storage.read(UKeys.cartItemsKey);
    if (cartItemsList != null) {
      cartItems.assignAll(
        cartItemsList.map(
          (item) => CartItemModel.fromJson(item as Map<String, dynamic>),
        ),
      );
      updateCartTotals();
    }
  }

  /// Add items in the cart
  void addToCart(ProductModel product) {
    if (productQuantityInCart < 1) {
      USnackBarHelpers.customToast(message: "Select Quantity");
      return;
    }

    if (product.productType == ProductType.variable.toString() &&
        variationController.selectedVariation.value.id.isEmpty) {
      USnackBarHelpers.customToast(message: "Select Variation");
      return;
    }

    if (product.productType == ProductType.variable.toString()) {
      if (variationController.selectedVariation.value.stock < 1) {
        USnackBarHelpers.warningSnackBar(
          title: "Out of Stock",
          message: "This variation is out of stock",
        );
        return;
      } else {
        if (product.stock < 1) {
          USnackBarHelpers.warningSnackBar(
            title: "Out of Stock",
            message: "This product is out of stock",
          );
        }
      }
    }
    // Convert ProductModel to CartItemModel with given Quantity
    CartItemModel selectedCartItem = convertToCartItem(
      product,
      productQuantityInCart.value,
    );
    // Check if already added in the cart
    int index = cartItems.indexWhere(
      (cartItem) =>
          // ignore: unrelated_type_equality_checks
          cartItem.productId == selectedCartItem &&
          selectedCartItem.variationId == cartItem.variationId,
    );
    if (index >= 0) {
      cartItems[index].quantity = selectedCartItem.quantity;
    } else {
      cartItems.add(selectedCartItem);
    }
    updateCart();
    USnackBarHelpers.customToast(
      message: "Your product has been added to the Cart",
    );
  }

  /// Direct Checkout single product
  Future<void> checkout(ProductModel product) async {
    // clear the cart
    cartItems.clear();

    // set quantity to 1 by default
    productQuantityInCart.value = 1;

    // check variation of product if it is variable product
    if (product.productType == ProductType.variable.toString() &&
        variationController.selectedVariation.value.id.isEmpty) {
      USnackBarHelpers.customToast(message: "Select Variation");
      return;
    }

    // Out of Stock Status
    if (product.productType == ProductType.variable.toString()) {
      if (variationController.selectedVariation.value.stock < 1) {
        USnackBarHelpers.warningSnackBar(
          title: 'Out of Stock',
          message: 'This variation is out of stock',
        );
        return;
      }
    } else {
      if (product.stock < 1) {
        USnackBarHelpers.warningSnackBar(
          title: 'Out of Stock',
          message: 'This product is out of stock',
        );
      }
    }

    // Convert the ProductModel to CartItemModel with given quantity
    CartItemModel selectedCartItem = convertToCartItem(
      product,
      productQuantityInCart.value,
    );

    // add item to cart
    cartItems.add(selectedCartItem);

    // update cart totals
    updateCartTotals();

    // redirect to checkout screen
    await Get.to(() => CheckoutScreen());

    // load previous cart items
    loadCartItems();
  }

  /// Add one item from cart
  void addOneToCart(CartItemModel item) {
    int index = cartItems.indexWhere(
      (cartItem) =>
          item.productId == cartItem.productId &&
          item.variationId == cartItem.variationId,
    );
    if (index >= 0) {
      cartItems[index].quantity += 1;
    } else {
      cartItems.add(item);
    }
    updateCart();
  }

  /// Remove one item from cart
  void removeOneFromCart(CartItemModel item) {
    int index = cartItems.indexWhere(
      (cartItem) =>
          item.productId == cartItem.productId &&
          item.variationId == cartItem.variationId,
    );
    if (index >= 0) {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
      } else {
        cartItems[index].quantity == 1
            ? removeFromCartDialog(index)
            : cartItems.removeAt(index);
      }
    }
    updateCart();
  }

  /// Show Dialog to remove item from the cart
  void removeFromCartDialog(int index) {
    Get.defaultDialog(
      title: "Remove Product",
      middleText: "Are you sure you want to remove this product",
      onConfirm: () {
        cartItems.removeAt(index);
        updateCart();
        USnackBarHelpers.customToast(message: "Product removed from the cart");
        Get.back();
      },
      onCancel: () {},
    );
  }

  /// Get Total Quantity of same specific product
  int getProductQuantityInCart(String productId) {
    final itemQuantity = cartItems
        .where((cartItem) => cartItem.productId == productId)
        .fold(
          0,
          ((previousValue, cartItem) => previousValue + cartItem.quantity),
        );
    return itemQuantity;
  }

  /// Get Variations Quantity
  int getVariationQuantityInCart(String productId, String variationId) {
    CartItemModel cartItemModel = cartItems.firstWhere(
      (item) => item.productId == productId && item.variationId == variationId,
      orElse: () => CartItemModel.empty(),
    );
    return cartItemModel.quantity;
  }

  /// Update Cart
  void updateCart() {
    updateCartTotals();
    saveCartItems();
    cartItems.refresh();
  }

  /// Save cart items into local storage
  void saveCartItems() {
    List<Map<String, dynamic>> cartItemsList = cartItems
        .map((item) => item.toJson())
        .toList();
    _storage.write(UKeys.cartItemsKey, cartItemsList);
  }

  /// Update total price & no of cart
  void updateCartTotals() {
    double calculateTotalPrice = 0.0;
    int calculateNoOfItems = 0;
    for (final item in cartItems) {
      calculateTotalPrice += (item.price) * item.quantity.toDouble();
      calculateNoOfItems += item.quantity;
    }

    totalCartPrice.value = calculateTotalPrice;
    noOfCartItems.value = calculateNoOfItems;
  }

  /// Convert ProductModel to Cart Item Model
  CartItemModel convertToCartItem(ProductModel product, int quantity) {
    if (product.productType == ProductType.single.toString()) {
      variationController.resetSelectedAttributes();
    }

    ProductVariationModel variation =
        variationController.selectedVariation.value;
    bool isVariation = variation.id.isNotEmpty;
    String image = isVariation ? variation.image : product.thumbnail;
    double price = isVariation
        ? variation.salePrice > 0.0
              ? variation.salePrice
              : variation.price
        : product.salePrice > 0.0
        ? product.salePrice
        : product.price;
    return CartItemModel(
      productId: product.id,
      quantity: quantity,
      title: product.title,
      brandName: product.brand != null ? product.brand!.name : '',
      image: image,
      price: price,
      selectedVariation: isVariation ? variation.attributeValues : null,
      variationId: variation.id,
    );
  }

  /// Clear the Cart
  void clearCart() {
    productQuantityInCart.value = 0;
    cartItems.clear();
    updateCart();
  }

  /// Initialize the product quantity in cart for the product details screen
  void updateAlreadyAddedProductCount(ProductModel product) {
    if (product.productType == ProductType.single.toString()) {
      productQuantityInCart.value = getProductQuantityInCart(product.id);
    } else {
      String variationId = variationController.selectedVariation.value.id;
      if (variationId.isNotEmpty) {
        productQuantityInCart.value = getVariationQuantityInCart(
          product.id,
          variationId,
        );
      } else {
        productQuantityInCart.value = 0;
      }
    }
  }
}
