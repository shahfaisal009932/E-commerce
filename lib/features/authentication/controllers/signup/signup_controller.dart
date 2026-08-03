import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/data/repositories/user/user_repository.dart';
import 'package:ecommerce_pro/features/authentication/models/user_model.dart';
import 'package:ecommerce_pro/features/authentication/screens/signup/verify_email.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  /// Variables
  final signUpFormKey = GlobalKey<FormState>();
  final isPasswordVisible = false.obs;
  final privacyPolicy = false.obs;

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();

  /// Function to Register the user with email and password
  Future<void> registerUser() async {
    try {
      // Start Loading
      UFullScreenLoader.openLoadingDialog(
        'We are processing your information...',
        '',
      );

      /// Check Internet Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      // Check Privacy Policy
      if (!privacyPolicy.value) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(
          title: 'Accept Privacy Policy',
          message:
              'In order to create account, you must have to read and accept the Privacy Policy & Terms of Use',
        );
        return;
      }

      // Form Validation
      if (!signUpFormKey.currentState!.validate()) {
        return;
      }

      /// Register the user using Firebase Authentication
      UserCredential userCredential = await AuthenticationRepository.instance
          .registerUser(email.text.trim(), password.text.trim());

      /// create user model
      UserModel userModel = UserModel(
        id: userCredential.user!.uid,
        firstName: firstName.text,
        lastName: lastName.text,
        userName: '${firstName.text} + ${lastName.text}',
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
      );

      // Save user record
      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(userModel);

      // success message
      USnackBarHelpers.successSnackBar(
        title: 'Congratulations!',
        message: 'Your account has been created! Verify email to continue',
      );

      UFullScreenLoader.stopLoading();

      // redirect to verify email screen
      Get.to(() => VerifyEmailScreen(email: email.text));
    } catch (e) {
      // Stop Loading
      UFullScreenLoader.stopLoading();

      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    }
  }
}
