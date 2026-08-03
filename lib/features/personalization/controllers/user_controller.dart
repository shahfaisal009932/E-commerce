import 'dart:io';

import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/data/repositories/user/user_repository.dart';
import 'package:ecommerce_pro/features/authentication/models/user_model.dart';
import 'package:ecommerce_pro/features/authentication/screens/login/login.dart';
import 'package:ecommerce_pro/features/personalization/screens/edit_profile/widgets/re_authenticate_user_form.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as dio;

class UserController extends GetxController {
  static UserController get instance => Get.find();

  /// Variables
  final _userRepository = Get.put(UserRepository());
  Rx<UserModel> user = UserModel.empty().obs;
  RxBool profileLoading = false.obs;
  RxBool isProfileUploading = false.obs;

  /// Re-Authenticate Form Variables
  final email = TextEditingController();
  final password = TextEditingController();
  final reAuthFormKey = GlobalKey<FormState>();
  RxBool isPasswordVisible = false.obs;

  @override
  void onInit() {
    fetchUserDetails();
    super.onInit();
  }

  // Function to save the user record
  Future<void> saveUserRecord(UserCredential userCredential) async {
    try {
      /// First update Rx Variable and then cheak if user data is already stored, If not then store
      await fetchUserDetails();

      if (user.value.id.isEmpty) {
        // Convert Full Name to FirstName & LastName
        final namePart = UserModel.namePart(userCredential.user!.displayName);
        final username = '${userCredential.user!.displayName}';

        // create user model
        UserModel userModel = UserModel(
          id: userCredential.user!.uid,
          firstName: namePart[0],
          lastName: namePart.length > 1 ? namePart.sublist(1).join(' ') : "",
          userName: username,
          email: userCredential.user!.email ?? "",
          phoneNumber: userCredential.user!.phoneNumber ?? "",
          profilePicture: userCredential.user!.photoURL ?? "",
        );

        // save user record
        await _userRepository.saveUserRecord(userModel);
      }
    } catch (e) {
      USnackBarHelpers.warningSnackBar(
        title: "Data not saved",
        message: "Something went wrong while saving your information",
      );
    }
  }

  /// Function to Fetch user datails
  Future<void> fetchUserDetails() async {
    try {
      profileLoading.value = true;
      UserModel user = await _userRepository.fetchUserDetails();
      this.user(user);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileLoading.value = false;
    }
  }

  /// [Popup] - Popup to Delete Account Confirmation
  void deleteAccountWarningPopup() {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(USizes.md),
      title: "Delete Account",
      middleText: "Are you sure you want to delete account permanently?",
      confirm: ElevatedButton(
        onPressed: () => deleteUserAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          side: BorderSide(color: Colors.red),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: USizes.lg),
          child: Text("Delete"),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Get.back(),
        child: Text("Cancel"),
      ),
    );
  }

  /// Delete Account
  Future<void> deleteUserAccount() async {
    try {
      // Start Loading
      UFullScreenLoader.openLoadingDialog("Processing...", "");

      // Re-Authentication User
      final authRepository = AuthenticationRepository.instance;
      final provider = authRepository.currentUser!.providerData
          .map((e) => e.providerId)
          .first;

      // If Google Provider
      if (provider == 'google.com') {
        await authRepository.signInWithGoogle();
        await authRepository.deleteAccount();
        UFullScreenLoader.stopLoading();
        Get.offAll(() => LoginScreen());
        // If Email/Password Provider
      } else if (provider == 'password') {
        UFullScreenLoader.stopLoading();
        Get.to(() => ReAuthenticateUserForm());
      }
    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: "Error", message: e.toString());
    }
  }

  /// ReAuthenticate User With Email and Password
  Future<void> reAuthenticateUser() async {
    try {
      // Start Loading
      UFullScreenLoader.openLoadingDialog("Processing...", "");

      // Check Internet Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (reAuthFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      /// Re Authenticate User with email and password
      await AuthenticationRepository.instance
          .reAuthenticateUserWithEmailAndPassword(
            email.text.trim(),
            password.text.trim(),
          );
      await AuthenticationRepository.instance.deleteAccount();

      // Loading Screen
      UFullScreenLoader.stopLoading();

      Get.offAll(() => LoginScreen());
    } catch (e) {
      // Loading Screen
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: "Failed", message: e.toString());
    }
  }

  // Update your Profile Picture
  Future<void> updateProfilePicture() async {
    try {
      // Start Loading
      isProfileUploading.value = true;
      // Pick Image From Gallery
      XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
      );
      if (image == null) {
        return;
      }

      // Convert XFile to File
      File file = File(image.path);

      // delete user current profile picture
      if (user.value.publicId.isNotEmpty) {
        await _userRepository.deleteProfilePicture(user.value.publicId);
      }

      // Upload profile picture to cloudinary
      dio.Response response = await _userRepository.uploadImage(file);

      if (response.statusCode == 200) {
        // Get Data
        final data = response.data;
        final imageUrl = data['url'];
        final publicId = data['public_id'];

        // update profile picture from FireStore
        await _userRepository.updateSingleField({
          'profilePicture': imageUrl,
          'publicId': publicId,
        });

        // update profile and publicId from RX User
        user.value.profilePicture = imageUrl;
        user.value.publicId = publicId;
        user.refresh();

        // Success Message
        USnackBarHelpers.successSnackBar(
          title: "Congratulations",
          message: 'Profile picture uploaded successfully',
        );
      } else {
        throw "Failed to upload profile picture. Please try again";
      }
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: "Failed", message: e.toString());
    } finally {
      isProfileUploading.value = false;
    }
  }
}
