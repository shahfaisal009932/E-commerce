import 'package:ecommerce_pro/data/repositories/user/user_repository.dart';
import 'package:ecommerce_pro/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_pro/navigation_menu.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class ChangeNameController extends GetxController {
  static ChangeNameController get instance => Get.find();

  /// Variables
  final _userController = UserController.instance;
  final _userRepository = UserRepository.instance;
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final updateUserFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    initializedNames();
    super.onInit();
  }

  void initializedNames() {
    firstName.text = _userController.user.value.firstName;
    lastName.text = _userController.user.value.lastName;
  }

  Future<void> updateUserName() async {
    try {
      // Start Loading
      UFullScreenLoader.openLoadingDialog(
        "We are updating your information...",
        "",
      );

      // Check Internet Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!updateUserFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // Update User Name from FireStore
      Map<String, dynamic> map = {
        'firstName': firstName.text,
        'lastName': lastName.text,
      };
      _userRepository.updateSingleField(map);

      // Update user from RX User
      _userController.user.value.firstName = firstName.text;
      _userController.user.value.lastName = lastName.text;

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Redirect
      Get.offAll(() => NavigationMenu());

      // Success Message
      USnackBarHelpers.successSnackBar(
        title: "Congratulations",
        message: "Your name has been updated",
      );
    } catch (e) {
      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Error Message
      USnackBarHelpers.errorSnackBar(
        title: "Update Name Failed",
        message: e.toString(),
      );
    }
  }
}
