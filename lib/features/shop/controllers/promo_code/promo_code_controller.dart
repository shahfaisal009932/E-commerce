import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/data/repositories/promo_code/promo_code_repository.dart';
import 'package:ecommerce_pro/features/shop/controllers/cart/cart_controller.dart';
import 'package:ecommerce_pro/features/shop/models/promo_code_model.dart';
import 'package:ecommerce_pro/utils/constants/enums.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/helper/pricing_calculator.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';

class PromoCodeController extends GetxController {
  static PromoCodeController get instance => Get.find();

  /// Variables
  final _repository = Get.put(PromoCodeRepository());
  final cartController = CartController.instance;
  Rx<PromoCodeModel> appliedPromoCode = PromoCodeModel.empty().obs;
  RxString promoCode = ''.obs;
  RxBool isLoading = false.obs;

  // on promo code chanded
  void onPromoChanged(String value) => promoCode.value = value;

  /// Apply promo code
  Future<void> applyPromoCode() async {
    try {
      // start loading
      isLoading.value = true;

      // check internet connection
      bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        USnackBarHelpers.warningSnackBar(
          title: 'No Internet Connection',
          message: 'Please cheak your internet connection',
        );
        return;
      }

      // get promo code details
      PromoCodeModel promoCode = await _repository.fetchSinglePromoCode(
        this.promoCode.value,
      );
      if (promoCode.id.isEmpty) {
        USnackBarHelpers.warningSnackBar(
          title: 'Invalid Promo Code',
          message: 'Please enter a valid promo code',
        );
        return;
      }

      // cheack promo code duration
      DateTime now = DateTime.now();
      if (promoCode.endDate!.isBefore(now)) {
        USnackBarHelpers.warningSnackBar(
          title: 'Promo Code Expired',
          message: 'This promo code has expired',
        );
        return;
      }

      // chech if promo code is active
      if (!promoCode.isActive) {
        USnackBarHelpers.warningSnackBar(
          title: 'Promo Code not Active',
          message: 'This promo code is not active',
        );
        return;
      }

      // check order minimum price
      double subTotal = cartController.totalCartPrice.value;
      double totalPrice = UPricingCalculator.calculateTotalPrice(
        subTotal,
        'India',
      );
      if (!(totalPrice >= promoCode.minOrderPrice)) {
        USnackBarHelpers.warningSnackBar(
          title: 'Promo Code Not Applicable',
          message:
              'Minimum order must be ${UTexts.currency}${promoCode.minOrderPrice.toStringAsFixed(0)} to use this code',
        );
        return;
      }

      // check available promo code
      if (!(promoCode.noOfPromoCodes > 0)) {
        USnackBarHelpers.warningSnackBar(
          title: 'Promo Code Expired',
          message: 'This promo code has expired',
        );
        return;
      }

      // Check if already applied promo code
      List<String> userIds = promoCode.userIds ?? [];
      String currUserId = AuthenticationRepository.instance.currentUser!.uid;
      if (userIds.contains(currUserId)) {
        USnackBarHelpers.warningSnackBar(
          title: 'Already Applied',
          message: 'You have already applied this promo code',
        );
        return;
      }

      // Assign to Rx Variable
      appliedPromoCode.value = promoCode;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(
        title: 'Promo Code Error',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Calculate price after promo code applied
  double calculatePriceAfterDiscount(
    PromoCodeModel promoCode,
    double totalPrice,
  ) {
    if (promoCode.id.isNotEmpty) {
      if (promoCode.discountType == DiscountType.percentage) {
        return UPricingCalculator.calculatePercentageDiscount(
          totalPrice,
          promoCode.discount,
        );
      } else {
        return UPricingCalculator.calculateFixedDiscount(
          totalPrice,
          promoCode.discount,
        );
      }
    }
    return totalPrice;
  }

  /// Get Discount Price
  String getDiscountPrice() {
    if (appliedPromoCode.value.id.isEmpty) return '';
    if (appliedPromoCode.value.discountType == DiscountType.percentage) {
      return '${appliedPromoCode.value.discount}%';
    } else {
      return '${UTexts.currency}${appliedPromoCode.value.discount}';
    }
  }

  /// Decrease no of promo codes after successfilly applied
  Future<void> decreaseNoOfPromoCode() async {
    try {
      if (appliedPromoCode.value.id.isEmpty) return;

      int noOfPromoCodes = appliedPromoCode.value.noOfPromoCodes - 1;
      _repository.updateSingleField(
        appliedPromoCode.value,
        'noOfPromoCodes',
        noOfPromoCodes,
      );
    } catch (e) {
      USnackBarHelpers.errorSnackBar(
        title: 'Promo Code Error',
        message: e.toString(),
      );
    }
  }

  /// Function to add the user to applied promo code
  Future<void> addUserToPromoCode() async {
    try {
      if (appliedPromoCode.value.id.isEmpty) return;

      List<String> userIds = appliedPromoCode.value.userIds ?? [];
      userIds.add(AuthenticationRepository.instance.currentUser!.uid);
      await _repository.updateSingleField(
        appliedPromoCode.value,
        'userIds',
        userIds,
      );
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    }
  }
}
