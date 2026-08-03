import 'package:carousel_slider/carousel_controller.dart';
import 'package:ecommerce_pro/data/repositories/banner/banner_repository.dart';
import 'package:ecommerce_pro/features/shop/models/banners_model.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

class BannerController extends GetxController {
  static BannerController get instance => Get.find();

  /// Variables
  final _repository = Get.put(BannerRepository());
  RxList<BannerModel> banners = <BannerModel>[].obs;
  RxBool isLoading = false.obs;

  final  carouselController =
      CarouselSliderController();
  RxInt currentIndex = 0.obs;

  @override
  onInit() {
    fetchBanners();
    super.onInit();
  }
   
   /// On Carousel Page Changed
   void onPageChanged(int index) {
    currentIndex.value = index;
  }

  /// [fetch All Banners]
  Future<void> fetchBanners() async {
    try {
      // Start Loading
      isLoading.value = true;
      List<BannerModel> activeBanners = await _repository.fetchActiveBanners();
      banners.assignAll(activeBanners);
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
