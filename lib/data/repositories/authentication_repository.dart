import 'package:ecommerce_pro/data/repositories/user/user_repository.dart';
import 'package:ecommerce_pro/features/authentication/screens/login/login.dart';
import 'package:ecommerce_pro/features/authentication/screens/onboarding/onboarding.dart';
import 'package:ecommerce_pro/features/authentication/screens/signup/verify_email.dart';
import 'package:ecommerce_pro/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_pro/navigation_menu.dart';
import 'package:ecommerce_pro/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/firebase_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/format_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/platform_exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  final localStorage = GetStorage();
  final _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;

  @override
  void onReady() {
    // Remove the Splash Screen
    FlutterNativeSplash.remove();

    // Redirect to the right screen
    screenRedirect();

    // Get.put(CategoryRepository()).uploadCategory(UDummyData.categories);
    // Get.put(BannerRepository()).uploadBanner(UDummyData.banner);
    // Get.put(BrandRepository().uploadBrands(UDummyData.brands));
    // Get.put(ProductRepository()).uploadProducts(UDummyData.products);
    // Get.put(CategoryRepository()).uploadBrandCategory(UDummyData.brandCategory);
    // Get.put(CategoryRepository()).uploadProductCategory(UDummyData.productCategory);
    // Get.put(PromoCodeRepository()).uploadPromoCodes(UDummyData.promoCodes);
  }

  Future<void> screenRedirect() async {
    final user = _auth.currentUser;
    if (user != null) {
      // Check if user is verified
      if (user.emailVerified) {
        // if Verified, go to navigation menu
        Get.offAll(() => NavigationMenu());

        // Initialize user specific space
        await GetStorage.init(user.uid);
      } else {
        // if not verified, go to verify email screen
        Get.offAll(() => VerifyEmailScreen(email: user.email));
      }
    } else {
      // write isFirstTime If Null
      localStorage.writeIfNull('isFirstTime', true);

      // Check if user is first time
      localStorage.read('isFirstTime') != true
          ? Get.offAll(() => LoginScreen())
          : Get.offAll(() => OnboardingScreen());
    }
  }

  /// [Authentication] - With Email & Password
  Future<UserCredential> registerUser(String email, String password) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// [Authentication] -Email Sign In
  Future<UserCredential> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// [Authentication] -Google Sign In
  Future<UserCredential> signInWithGoogle() async {
    try {
      // Show Popup to select google account
      final GoogleSignInAccount? googleAccount = await GoogleSignIn().signIn();

      // User cancelled
      if (googleAccount == null) {
        throw 'Google Sign In cancelled by user.';
      }

      // Get the auth details from the request
      final GoogleSignInAuthentication? googleAuth =
          // ignore: invalid_null_aware_operator
          await googleAccount?.authentication;

      // create Firebase credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth?.idToken,
        accessToken: googleAuth?.accessToken,
      );

      // Sign In using google credential
      UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// -----[EmailVerification]----With Email & Password
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// --------[ForgetPassword]  -- send email to reset password--------
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// --------[] - Logout the user
  Future<void> reAuthenticateUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await currentUser!.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// --------[Logout] - Logout the user
  Future<void> logout() async {
    try {
      FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
      Get.offAll(() => LoginScreen());
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// ---------[DeleteUser] - Delete User Account
  Future<void> deleteAccount() async {
    try {
      await UserRepository.instance.removeUserRecord(currentUser!.uid);

      // Remove Profile Picture from Cloudinary
      String publicId = UserController.instance.user.value.publicId;
      if (publicId.isNotEmpty) {
        UserRepository.instance.deleteProfilePicture(publicId);
      }

      await _auth.currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      throw UFirebaseAuthExceptions(e.code).message;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }
}
