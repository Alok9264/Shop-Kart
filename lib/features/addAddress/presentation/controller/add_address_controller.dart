import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/add_address_model.dart';
import '../../data/repo/add_address_repo.dart';

class AddAddressController extends GetxController {
  final AddAddressRepo repository;

  AddAddressController({required this.repository});

  var isLoading = false.obs;
  final isDefault = false.obs;

  final nameController = TextEditingController();
  final receiverNameController = TextEditingController();
  final phoneController = TextEditingController();
  final line1Controller = TextEditingController();
  final line2Controller = TextEditingController();
  final landmarkController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();
  final tagController = TextEditingController();

  void submitAddress() {
    final address = AddAddressModel(
      userId: "69ec66675ff85e47790a5b55",
      name: nameController.text,
      receiverName: receiverNameController.text,
      receiverMobileNo: phoneController.text,
      addressLine1: line1Controller.text,
      addressLine2: line2Controller.text,
      landmark: landmarkController.text,
      city: cityController.text,
      pincode: pincodeController.text,
      tag: tagController.text,
      isDefault: isDefault.value,
    );

    saveNewAddress(address);
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }

  Future<void> saveNewAddress(AddAddressModel addressData) async {
    try {
      isLoading(true);

      final response = await repository.addAddress(addressData);

      if (response != null && response.success) {
        Get.back();
        Get.snackbar(
          "Success",
          response.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          "Error",
          response?.message ?? "Something went wrong",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
