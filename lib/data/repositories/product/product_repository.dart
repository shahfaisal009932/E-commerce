import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_pro/data/services/cloudinary_services.dart';
import 'package:ecommerce_pro/features/shop/models/product_model.dart';
import 'package:ecommerce_pro/utils/constants/keys.dart';
import 'package:ecommerce_pro/utils/exceptions/firebase_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/format_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/platform_exceptions.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class ProductRepository extends GetxController {
  static ProductRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;
  final _cloudinaryServices = Get.put(CloudinaryServices());

  ///[Upload] - Function to upload List of products to Firebase
  Future<void> uploadProducts(List<ProductModel> products) async {
    try {
      for (ProductModel product in products) {
        final Map<String, String> uploadedImageMap = {};

        // upload thumbnail to cloudinary
        File thumbNailFile = await UHelperFunctions.assetToFile(
          product.thumbnail,
        );
        dio.Response response = await _cloudinaryServices.uploadImage(
          thumbNailFile,
          UKeys.productsFolder,
        );
        if (response.statusCode == 200) {
          String url = response.data['url'];
          uploadedImageMap[product.thumbnail] = url;
          product.thumbnail = url;
        }

        /// upload product images
        if (product.images != null && product.images!.isNotEmpty) {
          List<String> imageUrls = [];

          // upload image one by one
          for (String image in product.images!) {
            File imageFile = await UHelperFunctions.assetToFile(image);
            dio.Response response = await _cloudinaryServices.uploadImage(
              imageFile,
              UKeys.productsFolder,
            );
            if (response.statusCode == 200) {
              imageUrls.add(response.data['url']);
            }
          }

          // upload product variation image
          if (product.productVariations != null &&
              product.productVariations!.isNotEmpty) {
            for (int i = 0; i < product.images!.length; i++) {
              uploadedImageMap[product.images![i]] = imageUrls[i];
            }

            // update product variation images
            for (final variation in product.productVariations!) {
              final match = uploadedImageMap.entries.firstWhere(
                (entry) => entry.key == variation.image,
                orElse: () => MapEntry('', ''),
              );
              if (match.key.isNotEmpty) {
                variation.image = match.value;
              }
            }
          }

          // assign image urls to product
          product.images!.clear();
          product.images!.assignAll(imageUrls);
        }

        // upload product to firestore
        await _db
            .collection(UKeys.productsCollection)
            .doc(product.id)
            .set(product.toJson());
      }
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch] - Function to fetch List of All products from Firebase
  Future<List<ProductModel>> fetchAllProducts() async {
    try {
      final query = await _db.collection(UKeys.productsCollection).get();

      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// [Fetch] - Function to fetch single product from firebase
  Future<ProductModel> fetchSingleProduct(String productId) async {
    try {
      final query = await _db
          .collection(UKeys.productsCollection)
          .doc(productId)
          .get();

      if (query.id.isNotEmpty) {
        ProductModel product = ProductModel.fromSnapshot(query);
        return product;
      }

      return ProductModel.empty();
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch] - Function to fetch List of products from Firebase
  Future<List<ProductModel>> fetchFeaturedProducts() async {
    try {
      final query = await _db
          .collection(UKeys.productsCollection)
          .where('isFeatured', isEqualTo: true)
          .limit(4)
          .get();
      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch All Featured Pdoducts] - Function to fetch all List of products from Firebase
  Future<List<ProductModel>> fetchAllFeaturedProducts() async {
    try {
      final query = await _db
          .collection(UKeys.productsCollection)
          .where('isFeatured', isEqualTo: true)
          .get();
      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch Products by Query] - Function to fetch products based on a query
  Future<List<ProductModel>> fetchProductsByQuery(Query query) async {
    try {
      final querySnapshot = await query.get();
      if (querySnapshot.docs.isNotEmpty) {
        List<ProductModel> products = querySnapshot.docs
            .map((document) => ProductModel.fromQuerySnapshot(document))
            .toList();
        return products;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch Products for Brand] - Function to fetch brand for a specific products
  Future<List<ProductModel>> getProductsForBrand({
    required String brandId,
    int limit = -1,
  }) async {
    try {
      final query = limit == -1
          ? await _db
                .collection(UKeys.productsCollection)
                .where('brand.id', isEqualTo: brandId)
                .get()
          : await _db
                .collection(UKeys.productsCollection)
                .where('brand.id', isEqualTo: brandId)
                .limit(limit)
                .get();

      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch Products for Brand] - Function to fetch categories for a specific products
  Future<List<ProductModel>> getProductsForCategory({
    required String categoryId,
    int limit = 4,
  }) async {
    try {
      final productCategoryQuery = limit == -1
          ? await _db
                .collection(UKeys.productCategoryCollection)
                .where('categoryId', isEqualTo: categoryId)
                .get()
          : await _db
                .collection(UKeys.productCategoryCollection)
                .where('categoryId', isEqualTo: categoryId)
                .limit(limit)
                .get();
      List<String> productIds = productCategoryQuery.docs
          .map((doc) => doc['productId'] as String)
          .toList();
      final productQuery = await _db
          .collection(UKeys.productsCollection)
          .where(FieldPath.documentId, whereIn: productIds)
          .get();
      List<ProductModel> products = productQuery.docs
          .map((doc) => ProductModel.fromSnapshot(doc))
          .toList();
      return products;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  ///[Fetch] - Function to fetch List of products from Firebase
  Future<List<ProductModel>> getFavouriteProducts(
    List<String> productIds,
  ) async {
    try {
      final query = await _db
          .collection(UKeys.productsCollection)
          .where(FieldPath.documentId, whereIn: productIds)
          .get();
      if (query.docs.isNotEmpty) {
        List<ProductModel> products = query.docs
            .map((document) => ProductModel.fromSnapshot(document))
            .toList();
        return products;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Please try again';
    }
  }

  /// Get product Stock Status
  String getProductStockStatus(int stock) {
    return stock > 0 ? 'In Stock' : 'Out of Stock';
  }

  ///
  // Future<void> shareProduct(ProductModel product) async {
  //   try {
  //     // check internet connection
  //     bool isConnected = await NetworkManager.instance.isConnected();
  //     if (!isConnected) {
  //       USnackBarHelpers.errorSnackBar(
  //         title: 'No Internet',
  //         message: 'Please check your internet',
  //       );
  //       return;
  //     }

  //     // create link and share product
  //     BranchServices.instance.createLink(product);
  //   } catch (e) {
  //     USnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
  //   }
  // }
}
