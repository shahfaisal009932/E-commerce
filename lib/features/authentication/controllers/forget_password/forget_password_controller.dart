import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/features/authentication/screens/forget_password/reset_password.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  /// Variables
  final email = TextEditingController();
  final forgetPasswordFormKey = GlobalKey<FormState>();

  /// Send email to forget password
  Future<void> sendPasswordResetEmail() async {
    try {
      /// Start Loading
      UFullScreenLoader.openLoadingDialog("Processing your request...", "");

      /// Check Internet Connection
      bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: "No Internet Connection");
        return;
      }

      /// Form Validation
      if (!forgetPasswordFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      /// Send email to reset password
      AuthenticationRepository.instance.sendPasswordResetEmail(
        email.text.trim(),
      );

      /// Stop Loading
      UFullScreenLoader.stopLoading();

      /// Success Message
      USnackBarHelpers.successSnackBar(
        title: "Email Sent",
        message: "Email Link Sent to Reset your Password",
      );

      /// Redirect
      Get.offAll(() => ResetPasswordScreen(email: email.text.trim()));
    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(
        title: "Failed Forget Password",
        message: e.toString(),
      );
    }
  }

  /// Resend email to forget password
  Future<void> resendPasswordResetEmail() async {
    try {
      /// Start Loading
      UFullScreenLoader.openLoadingDialog("Processing your request...", "");

      /// Check Internet Connection
      bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: "No Internet Connection");
        return;
      }

      /// Resend email to reset password
      await AuthenticationRepository.instance.sendPasswordResetEmail(
        email.text,
      );

      /// Stop Loading
      UFullScreenLoader.stopLoading();

      /// Success Message
      USnackBarHelpers.successSnackBar(
        title: "Email Sent",
        message: "Email Link Sent to Reset your Password",
      );
    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(
        title: "Failed Forget Password",
        message: e.toString(),
      );
    }
  }
}
