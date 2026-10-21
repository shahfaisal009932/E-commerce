import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/features/personalization/controllers/address_controller.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class UBillingAddressSection extends StatelessWidget {
  const UBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());
    controller.getAllAddresses();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// [Text]- Billing Address
        USectionHeading(
          title: "Billing Address",
          buttonTitle: "Change",
          onPressed: () => controller.selectNewAddressBottomSheet(context),
        ),
        Obx(() {
          final address = controller.selectedAddress.value;
          if (address.id.isEmpty) {
            return Text("Select Address");
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(address.name, style: Theme.of(context).textTheme.titleLarge),
              SizedBox(width: USizes.spaceBtwItems / 2),

              Row(
                children: [
                  Icon(
                    Icons.phone,
                    size: USizes.iconSm,
                    color: UColors.darkGrey,
                  ),
                  SizedBox(width: USizes.spaceBtwItems),
                  Text(address.phoneNumber),
                ],
              ),
              SizedBox(width: USizes.spaceBtwItems / 2),

              Row(
                children: [
                  Icon(
                    Icons.location_history,
                    size: USizes.iconSm,
                    color: UColors.darkGrey,
                  ),
                  SizedBox(width: USizes.spaceBtwItems),
                  Expanded(child: Text(address.toString(), softWrap: true)),
                ],
              ),
            ],
          );
        }),
      ],
    );
  }
}
