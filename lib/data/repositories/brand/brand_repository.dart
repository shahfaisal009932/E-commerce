import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_pro/data/services/cloudinary_services.dart';
import 'package:ecommerce_pro/features/shop/models/brand_model.dart';
import 'package:ecommerce_pro/utils/constants/keys.dart';
import 'package:ecommerce_pro/utils/exceptions/firebase_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/format_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/platform_exceptions.dart';
import 'package:ecommerce_pro/utils/helper/helper_functions.dart';
import 'package:flutter/services.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:dio/dio.dart' as dio;

class BrandRepository extends GetxController {
  static BrandRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;
  final _cloudinaryServices = Get.put(CloudinaryServices());

  /// [Upload] - Function to upload all brands
  Future<void> uploadBrands(List<BrandModel> brands) async {
    try {
      for (final brand in brands) {
        // convert asset path to file
        File brandImage = await UHelperFunctions.assetToFile(brand.image);

        // upload brand image to cloudinary
        dio.Response response = await _cloudinaryServices.uploadImage(
          brandImage,
          UKeys.brandsFolder,
        );
        if (response.statusCode == 200) {
          brand.image = response.data['url'];
        }

        // store data to Firebase FireStore
        await _db
            .collection(UKeys.brandsCollection)
            .doc(brand.id)
            .set(brand.toJson());
        print('Brand ${brand.name} uploaded Successfully');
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

  /// [fetch] - Function to get all brands
  Future<List<BrandModel>> fetchBrands() async {
    try {
      final query = await _db.collection(UKeys.brandsCollection).get();
      if (query.docs.isNotEmpty) {
        List<BrandModel> brands = query.docs
            .map((document) => BrandModel.fromSnapshot(document))
            .toList();
        return brands;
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
}
