import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/button/social_buttons.dart';
import 'package:ecommerce_pro/commom/widgets/login_signup/form_divider.dart';
import 'package:ecommerce_pro/features/authentication/controllers/signup/signup_controller.dart';
import 'package:ecommerce_pro/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/constants/text.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignupController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              /// Title
              Text(
                UTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: USizes.spaceBtwSections),

              /// Form
              USignupForm(),
              SizedBox(height: USizes.spaceBtwSections),

              /// Divider
              UFormDivider(title: UTexts.orSignupWith),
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
