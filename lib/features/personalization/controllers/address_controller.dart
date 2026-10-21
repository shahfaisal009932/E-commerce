import 'package:ecommerce_pro/commom/widgets/button/elevated_button.dart';
import 'package:ecommerce_pro/commom/widgets/loaders/circular_loader.dart';
import 'package:ecommerce_pro/commom/widgets/texts/section_heading.dart';
import 'package:ecommerce_pro/data/repositories/address/address_repository.dart';
import 'package:ecommerce_pro/features/personalization/models/address_model.dart';
import 'package:ecommerce_pro/features/personalization/screens/address/add_new_address.dart';
import 'package:ecommerce_pro/features/personalization/screens/address/widgets/single_address.dart';
import 'package:ecommerce_pro/utils/constants/sizes.dart';
import 'package:ecommerce_pro/utils/helper/cloud_helper_functions.dart';
import 'package:ecommerce_pro/utils/helper/network_manager.dart';
import 'package:ecommerce_pro/utils/popups/full_screen_loader.dart';
import 'package:ecommerce_pro/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  /// Variables
  final _repository = Get.put(AddressRepository());
  Rx<AddressModel> selectedAddress = AddressModel.empty().obs;
  RxBool refreshData = false.obs;

  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final postalCode = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final country = TextEditingController();
  GlobalKey<FormState> addressFormKey = GlobalKey<FormState>();

  /// Function to add a new address of the user
  Future<void> addNewAddress() async {
    try {
      UFullScreenLoader.openLoadingDialog("Storing Address...", '');

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        return;
      }

      if (!addressFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      AddressModel address = AddressModel(
        id: '',
        name: name.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        street: street.text.trim(),
        city: city.text.trim(),
        state: state.text.trim(),
        postalCode: postalCode.text.trim(),
        country: country.text.trim(),
        dateTime: DateTime.now(),
      );

      String addressId = await _repository.addAddress(address);

      // Update Address Id
      address.id = addressId;

      // update selected address
      selectAddress(address);

      UFullScreenLoader.stopLoading();
      USnackBarHelpers.successSnackBar(
        title: 'Congratulations',
        message: 'Your address has been saved successfully',
      );
      //refresh Address Data
      refreshData.toggle();
      resetFormFields();
      // pop the screen
      Navigator.pop(Get.context!);
      Navigator.pop(Get.context!);
    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }
  }

  /// Function to get all addresses of the user
  Future<List<AddressModel>> getAllAddresses() async {
    try {
      List<AddressModel> addresses = await _repository.fetchUserAddress();
      selectedAddress.value = addresses.firstWhere(
        (address) => address.selectedAddress,
        orElse: () => AddressModel.empty(),
      );
      return addresses;
    } catch (e) {
      USnackBarHelpers.errorSnackBar(title: 'Failes!', message: e.toString());
      return <AddressModel>[];
    }
  }

  /// Function to select an address
  Future<void> selectAddress(AddressModel newSelectedAddress) async {
    try {
      Get.defaultDialog(
        title: '',
        onWillPop: () async {
          return false;
        },
        barrierDismissible: false,
        backgroundColor: Colors.transparent,
        content: UCircularLoader(),
      );
      // un select the already selected address
      if (selectedAddress.value.id.isNotEmpty) {
        await _repository.updateSelectedField(selectedAddress.value.id, false);
      }

      // assign selected address
      newSelectedAddress.selectedAddress = true;
      selectedAddress.value = newSelectedAddress;

      // set selected address true in firebase
      await _repository.updateSelectedField(selectedAddress.value.id, true);

      //
      Get.back();
    } catch (e) {
      Get.back();
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }
  }

  /// Function to show Bottom Sheet to select address
  Future<void> selectNewAddressBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (context) => Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.all(USizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  USectionHeading(
                    title: 'Select Address',
                    showActionButton: false,
                  ),
                  SizedBox(height: USizes.spaceBtwItems),
                  FutureBuilder(
                    future: getAllAddresses(),
                    builder: (context, snapshot) {
                      final widget =
                          UCloudHelperFunctions.checkMultiRecordState(
                            snapshot: snapshot,
                          );
                      if (widget != null) {
                        return widget;
                      }
                      return ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: USizes.spaceBtwItems),
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) => USingleAddress(
                          address: snapshot.data![index],
                          onTap: () {
                            selectAddress(snapshot.data![index]);
                            Get.back();
                          },
                        ),
                      );
                    },
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                ],
              ),
            ),
          ),

          // Add address button
          Positioned(
            bottom: USizes.defaultSpace,
            left: USizes.defaultSpace * 2,
            right: USizes.defaultSpace * 2,
            child: UElevatedButton(
              onPressed: () => Get.to(() => AddNewAddressScreen()),
              child: Text('Add New Address'),
            ),
          ),
        ],
      ),
    );
  }

  /// Function to reset all text fields of the form
  void resetFormFields() {
    name.clear();
    phoneNumber.clear();
    street.clear();
    postalCode.clear();
    city.clear();
    state.clear();
    country.clear();
    addressFormKey.currentState!.reset();
  }
}
