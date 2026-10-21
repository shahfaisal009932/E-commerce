import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/features/personalization/controllers/address_controller.dart';
import 'package:ecommerce_pro/features/personalization/models/address_model.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';

class USingleAddress extends StatelessWidget {
  const USingleAddress({super.key, required this.address, required this.onTap});

  final AddressModel address;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    final dark = UHelperFunctions.isDarkMode(context);

    return Obx(() {
      final selectedAddressId = controller.selectedAddress.value.id;
      bool isSelected = selectedAddressId == address.id;
      return InkWell(
        onTap: onTap,
        child: URoundedContainer(
          width: double.infinity,
          showBorder: true,
          backgroundColor: isSelected
              ? UColors.primary.withValues(alpha: 0.5)
              : Colors.transparent,
          borderColor: isSelected
              ? Colors.transparent
              : dark
              ? UColors.darkGrey
              : UColors.grey,
          padding: EdgeInsets.all(USizes.md),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Name
                  Text(
                    address.name,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: USizes.spaceBtwItems / 2),

                  /// Phone Number
                  Text(
                    address.phoneNumber,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: USizes.spaceBtwItems / 2),

                  /// Address
                  Text(
                    address.toString(),
                    // maxLines: 1,
                    // overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              if (isSelected)
                Positioned(
                  top: 0,
                  bottom: 0,
                  right: 6,
                  child: Icon(Iconsax.tick_circle5),
                ),
            ],
          ),
        ),
      );
    });
  }
}
