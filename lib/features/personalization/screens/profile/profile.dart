import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/features/personalization/screens/address/address.dart';
import 'package:ecommerce_pro/features/personalization/screens/profile/widgets/profile_primary_header.dart';
import 'package:ecommerce_pro/features/personalization/screens/profile/widgets/settings_menu_tile.dart';
import 'package:ecommerce_pro/features/personalization/screens/profile/widgets/user_profile_tile.dart';
import 'package:ecommerce_pro/features/shop/screens/cart/cart.dart';
import 'package:ecommerce_pro/features/shop/screens/order/order.dart';

import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            UProfilePrimaryHeader(),

            Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
              child: Column(
                children: [
                  /// User Profile Details
                  UserProfileTile(),
                  SizedBox(height: USizes.spaceBtwItems),

                  /// Account Settings Heading
                  USectionHeading(
                    title: 'Account Settings',
                    showActionButton: false,
                  ),

                  /// Settings Options
                  SettingsMenuTile(
                    title: 'My Address',
                    subTitle: 'Set Shopping delivery addresses',
                    icon: Iconsax.safe_home,
                    onTap: () => Get.to(() => AddressScreen()),
                  ),
                  SettingsMenuTile(
                    title: 'My Cart',
                    subTitle: 'Add, remove products and move to checkout',
                    icon: Iconsax.shopping_cart,
                    onTap: () => Get.to(() => CartScreen()),
                  ),
                  SettingsMenuTile(
                    title: 'My Orders',
                    subTitle: 'View and manage your orders',
                    icon: Iconsax.bag_tick,
                    onTap: () => Get.to(() => OrderScreen()),
                  ),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Logout
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: AuthenticationRepository.instance.logout,
                      child: const Text('Logout'),
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
