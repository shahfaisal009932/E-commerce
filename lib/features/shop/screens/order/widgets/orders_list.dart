import 'package:ecommerce_pro/commom/widgets/custom_shapes/rounded_container.dart';
import 'package:ecommerce_pro/features/shop/controllers/order/order_controller.dart';
import 'package:ecommerce_pro/features/shop/models/order_model.dart';
import 'package:ecommerce_pro/navigation_menu.dart';
import 'package:ecommerce_pro/utils/constants/colors.dart';
import 'package:ecommerce_pro/utils/constants/images.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:ecommerce_pro/utils/popups/animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class UOrdersListItems extends StatelessWidget {
  const UOrdersListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final controller = Get.put(OrderController());
    return FutureBuilder(
      future: controller.fetchUserOrders(),
      builder: (context, snapshot) {
        // Handle Error, Loading and Empty State
        final nothingFound = UAnimationLoader(
          text: "No order yet!",
          showActionButton: true,
          actionText: "Let's fill it",
          animation: UImages.pencilAnimation,
          onActionPressed: () => Get.offAll(() => NavigationMenu()),
        );
        final widgit = UCloudHelperFunctions.checkMultiRecordState(
          snapshot: snapshot,
          nothingFound: nothingFound,
        );
        if (widgit != null) return widgit;

        List<OrderModel> orders = snapshot.data!;
        return ListView.separated(
          separatorBuilder: (context, index) =>
              SizedBox(height: USizes.spaceBtwItems),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            OrderModel order = orders[index];
            return URoundedContainer(
              showBorder: true,
              backgroundColor: dark ? UColors.dark : UColors.light,
              padding: EdgeInsets.all(USizes.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 1- Row
                  Row(
                    children: [
                      /// Ship Icon
                      Icon(Iconsax.ship),
                      SizedBox(width: USizes.spaceBtwItems / 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Title
                            Text(
                              order.orderStatusText,
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .apply(
                                    color: UColors.primary,
                                    fontWeightDelta: 1,
                                  ),
                            ),

                            /// Date
                            Text(
                              order.formattedOrderDate,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Iconsax.arrow_right_34, size: USizes.iconSm),
                      ),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtwItems),

                  /// 2 - Row
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            /// Tag Icon
                            Icon(Iconsax.tag),
                            SizedBox(width: USizes.spaceBtwItems / 2),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Order
                                  Text(
                                    "Order",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium,
                                  ),

                                  /// Order Value
                                  Text(
                                    order.id,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: Row(
                          children: [
                            /// Calender Icon
                            Icon(Iconsax.calendar),
                            SizedBox(width: USizes.spaceBtwItems / 2),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Shipping Date
                                  Text(
                                    "Shipping Date",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium,
                                  ),

                                  /// Date
                                  Text(
                                    order.formattedDeliveryDate,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
