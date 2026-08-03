import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UBillingAddressSection extends StatelessWidget {
  const UBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// [Text]- Billing Address
        USectionHeading(
          title: "Billing Address",
          buttonTitle: "Change",
          onPressed: () {},
        ),
        Text("Unknown User", style: Theme.of(context).textTheme.titleLarge),
        SizedBox(width: USizes.spaceBtwItems / 2),

        Row(
          children: [
            Icon(Icons.phone, size: USizes.iconSm, color: UColors.darkGrey),
            SizedBox(width: USizes.spaceBtwItems),
            Text("+91 9876543210"),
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
            Expanded(
              child: Text(
                "House No 168/18, Ghaziabad Uttar Pradesh India",
                softWrap: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
