import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/data/services/branch_services.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.primary,
      body: Center(child: CircularProgressIndicator(color: UColors.white)),
    );
  }
}

class LoadingController extends GetxController {
  static LoadingController get instance => Get.find();

  @override
  void onInit() {
    BranchServices.instance.trackLink((data) {
      AuthenticationRepository.instance.screenRedirect();
    }, onError: () => AuthenticationRepository.instance.screenRedirect());
    super.onInit();
  }
}
