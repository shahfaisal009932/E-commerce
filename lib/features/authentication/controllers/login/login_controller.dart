import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_pro/utils/constants/keys.dart';
import 'package:ecommerce_pro/utils/constants/private_keys.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  /// Variables

  final email = TextEditingController();
  final password = TextEditingController();
  RxBool isPasswordVisible = false.obs;
  RxBool rememberMe = false.obs;
  final loginFormKey = GlobalKey<FormState>();
  final localStorage = GetStorage();

  @override
  void onInit() {
    email.text = localStorage.read(UKeys.rememberMeEmail) ?? "";
    password.text = localStorage.read(PrivateKeys.rememberMePassword) ?? "";

    super.onInit();
  }

  /// Function to login the user with email and password
  Future<void> loginWithEmailAndPassword() async {
    try {
      // Start Loading
      UFullScreenLoader.openLoadingDialog("Logging you in...", "");

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: "No Internet Connection");
        return;
      }

      // Form Validation
      if (!loginFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // Save Data if remember me is checked
      if (rememberMe.value) {
        localStorage.write(UKeys.rememberMeEmail, email.text.trim());
        localStorage.write(
          PrivateKeys.rememberMePassword,
          password.text.trim(),
        );
      }

      // Login User with Email and Password
      await AuthenticationRepository.instance.loginWithEmailAndPassword(
        email.text.trim(),
        password.text.trim(),
      );

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(
        title: "Login Failed",
        message: e.toString(),
      );
    }
  }

  /// Google Sign In Authentication
  Future<void> googleSignIn() async {
    try {
      // Start Loading
      UFullScreenLoader.openLoadingDialog("Logging you in...", "");

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: "No Internet Connection");
        return;
      }

      // Google Authentication
      UserCredential userCredential = await AuthenticationRepository.instance
          .signInWithGoogle();

      // Save User Record
      await Get.put(UserController()).saveUserRecord(userCredential);

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Error Snack-bar
      USnackBarHelpers.errorSnackBar(
        title: "Login Failed",
        message: e.toString(),
      );
    }
  }
}
