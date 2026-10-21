import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_pro/data/repositories/authentication_repository.dart';
import 'package:ecommerce_pro/features/personalization/models/address_model.dart';
import 'package:ecommerce_pro/utils/constants/keys.dart';
import 'package:ecommerce_pro/utils/exceptions/firebase_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/format_exceptions.dart';
import 'package:ecommerce_pro/utils/exceptions/platform_exceptions.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class AddressRepository extends GetxController {
  static AddressRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// [Upload] store user address
  Future<String> addAddress(AddressModel address) async {
    try {
      final userId = AuthenticationRepository.instance.currentUser!.uid;
      final currentAddress = await _db
          .collection(UKeys.userCollection)
          .doc(userId)
          .collection(UKeys.addressCollection)
          .add(address.toJson());
      return currentAddress.id;
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while saving address Information. Please try again';
    }
  }

  /// [Fetch] fetch user address
  Future<List<AddressModel>> fetchUserAddress() async {
    try {
      final userId = AuthenticationRepository.instance.currentUser!.uid;
      if (userId.isEmpty) {
        throw 'User not found, Please login again';
      }
      final query = await _db
          .collection(UKeys.userCollection)
          .doc(userId)
          .collection(UKeys.addressCollection)
          .get();
      if (query.docs.isNotEmpty) {
        List<AddressModel> addresses = query.docs
            .map((doc) => AddressModel.fromDocumentSnapshot(doc))
            .toList();
        return addresses;
      }
      return [];
    } on FirebaseException catch (e) {
      throw UFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UFormatException();
    } on PlatformException catch (e) {
      throw UPlatformException(e.code).message;
    } catch (e) {
      throw 'Unable to find addresses. Please try again';
    }
  }

  ///
  Future<void> updateSelectedField(String addressId, bool selected) async {
    try {
      final userId = AuthenticationRepository.instance.currentUser!.uid;
      await _db
          .collection(UKeys.userCollection)
          .doc(userId)
          .collection(UKeys.addressCollection)
          .doc(addressId)
          .update({'selectedAddress': selected});
    } catch (e) {
      throw 'Unable to update selected address. Please try again';
    }
  }
}
