import 'package:aurakart/common/widgets/texts/section_heading.dart';
import 'package:aurakart/data/repositories/address/address_repository.dart';
import 'package:aurakart/features/personalization/models/address_model.dart';
import 'package:aurakart/features/personalization/screens/address/add_new_address.dart';
import 'package:aurakart/features/personalization/screens/address/widgets/single_address.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/cloud_helper_functions.dart';
import 'package:aurakart/utils/helpers/network_manager.dart';
import 'package:aurakart/utils/loaders/circular_loader.dart';
import 'package:aurakart/utils/popups/full_screen_loader.dart';
import 'package:aurakart/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final postalCode = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final country = TextEditingController();

  GlobalKey<FormState> addressFormkey = GlobalKey<FormState>();

  RxBool refreshData = true.obs;
  final Rx<AddressModel> selectedAddress = AddressModel.empty().obs;
  final addressRepository = Get.put(AddressRepository());

  void populateForEdit(AddressModel address) {
    name.text = address.name;
    phoneNumber.text = address.phoneNumber;
    street.text = address.street;
    postalCode.text = address.postalCode;
    city.text = address.city;
    state.text = address.state;
    country.text = address.country;
  }

  /// Fetch all user specific addresses
  Future<List<AddressModel>> getAllUserAddress() async {
    try {
      final addresses = await addressRepository.fecthUserAddresses();
      selectedAddress.value = addresses.firstWhere(
        (element) => element.selectedAddress,
        orElse: () => AddressModel.empty(),
      );
      return addresses;
    } catch (e) {
      ALoaders.errorSnackBar(title: 'Address not found', message: e.toString());
      return [];
    }
  }

  Future selectAddress(AddressModel newSelectedAddress) async {
    try {
      Get.defaultDialog(
        title: '',
        onWillPop: () async => false,
        barrierDismissible: false,
        backgroundColor: Colors.transparent,
        content: const ACircularLoader(),
      );

      if (selectedAddress.value.id.isNotEmpty) {
        await addressRepository.updateSelectedField(
            selectedAddress.value.id, false);
      }

      newSelectedAddress.selectedAddress = true;
      selectedAddress.value = newSelectedAddress;

      await addressRepository.updateSelectedField(
          selectedAddress.value.id, true);

      Get.back();
    } catch (e) {
      ALoaders.errorSnackBar(
          title: 'Error in Selection', message: e.toString());
    }
  }

  // Add or update address
  Future addNewAddress({AddressModel? existing}) async {
    try {
      AFullScreenLoader.openLoadingDialog(
        existing != null ? 'Updating Address...' : 'Storing Address...',
        AImages.docerAnimation,
      );

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        AFullScreenLoader.stopLoading();
        return;
      }

      if (!addressFormkey.currentState!.validate()) {
        AFullScreenLoader.stopLoading();
        return;
      }

      if (existing != null) {
        final updated = AddressModel(
          id: existing.id,
          name: name.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          street: street.text.trim(),
          city: city.text.trim(),
          state: state.text.trim(),
          postalCode: postalCode.text.trim(),
          country: country.text.trim(),
          selectedAddress: existing.selectedAddress,
          dateTime: existing.dateTime,
        );
        await addressRepository.updateAddress(updated);
        if (selectedAddress.value.id == updated.id) {
          selectedAddress.value = updated;
        }
      } else {
        final address = AddressModel(
          id: '',
          name: name.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          street: street.text.trim(),
          city: city.text.trim(),
          state: state.text.trim(),
          postalCode: postalCode.text.trim(),
          country: country.text.trim(),
          selectedAddress: true,
        );

        final id = await addressRepository.addAddress(address);
        address.id = id;
        await selectAddress(address);
      }

      AFullScreenLoader.stopLoading();

      ALoaders.successSnackBar(
        title: existing != null ? 'Updated' : 'Saved',
        message: existing != null
            ? 'Your address has been updated.'
            : 'Your address has been saved successfully.',
      );

      refreshData.toggle();
      resetFormFields();

      Navigator.of(Get.context!).pop();
    } catch (e) {
      AFullScreenLoader.stopLoading();
      ALoaders.errorSnackBar(title: 'Address error', message: e.toString());
    }
  }

  /// Show Address Modal Bottom Sheet at checkout
  Future<dynamic> selectNewAddressPopup(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        padding: const EdgeInsets.all(ASizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ASectionHeading(
                title: 'Select Address', showActionbutton: false),
            const SizedBox(height: ASizes.sm),
            FutureBuilder(
              future: getAllUserAddress(),
              builder: (_, snapshot) {
                final response = ACloudHelperFunctions.checkMultiRecordState(
                    snapshot: snapshot);

                if (response != null) return response;

                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (_, index) => ASingleAddress(
                    address: snapshot.data![index],
                    onTap: () async {
                      await selectAddress(snapshot.data![index]);
                      Get.back();
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: ASizes.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  resetFormFields();
                  Get.to(() => const AddNewAddressscreen());
                },
                child: const Text('Add new address'),
              ),
            )
          ],
        ),
      ),
    );
  }

  void resetFormFields() {
    name.clear();
    phoneNumber.clear();
    street.clear();
    postalCode.clear();
    city.clear();
    state.clear();
    country.clear();
    addressFormkey.currentState?.reset();
  }
}
