import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/features/shop/screens/order/widgets/orders_list.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          "Orders",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: Padding(padding: UPadding.screenPadding, child: UOrdersListItems()),
    );
  }
}
