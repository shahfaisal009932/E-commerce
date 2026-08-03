import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/button/social_buttons.dart';
import 'package:ecommerce_pro/commom/widgets/login_signup/form_divider.dart';
import 'package:ecommerce_pro/features/authentication/controllers/login/login_controller.dart';
import 'package:ecommerce_pro/features/authentication/screens/login/widgets/login_form.dart';
import 'package:ecommerce_pro/features/authentication/screens/login/widgets/login_header.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Header
              ULoginHeader(),
              SizedBox(height: USizes.spaceBtwSections),

              /// Form
              ULoginForm(),
              SizedBox(height: USizes.spaceBtwSections),

              /// Divider
              UFormDivider(title: UTexts.orSignInWith),
              SizedBox(height: USizes.spaceBtwSections),

              /// Footer
              USocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
