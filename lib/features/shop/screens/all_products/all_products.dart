import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_pro/commom/style/padding.dart';
import 'package:ecommerce_pro/commom/widgets/appbar/appbar.dart';
import 'package:ecommerce_pro/commom/widgets/products/sortable_products.dart';
import 'package:ecommerce_pro/commom/widgets/shimmer/vertical_product_shimmer.dart';
import 'package:ecommerce_pro/features/shop/controllers/product/all_products_controller.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({
    super.key,
    this.futureMethod,
    this.query,
    required this.title,
  });

  final String title;
  final Future<List<ProductModel>>? futureMethod;
  final Query? query;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(title, style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: FutureBuilder(
            future: futureMethod ?? controller.fetchProductsByQuery(query),
            builder: (context, snapshot) {
              final loader = UVerticalProductShimmer();
              final widget = UCloudHelperFunctions.checkMultiRecordState(
                snapshot: snapshot,
                loader: loader,
              );
              if (widget != null) return widget;

              final products = snapshot.data!;
              return USortableProducts(
                products: products,
              );
            },
          ),
        ),
      ),
    );
  }
}
