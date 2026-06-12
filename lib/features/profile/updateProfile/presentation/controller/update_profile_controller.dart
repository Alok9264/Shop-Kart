import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/update_profile_repo.dart';

class UpdateProfileController extends GetxController {
  UpdateProfileRepo _repo;
  UpdateProfileController(this._repo);

  var isLoading = false.obs;
  var selectedImage = ''.obs;
  var argumentsEmail = "".obs;

  // Text Editing Controllers.................................................
  late TextEditingController nameController;
  late TextEditingController phoneController;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    phoneController = TextEditingController();

    if (Get.arguments != null) {
      argumentsEmail.value = Get.arguments;
    }
    debugPrint("Argument : $argumentsEmail");
  }

  // Image Picking............................................................
  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      selectedImage.value = image.path;
      print("ImagePath : $selectedImage");
    }
  }

  // Update Profile............................................................
  Future<void> updateProfile() async {
    if (nameController.text.isEmpty && phoneController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "fill text file",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isLoading.value = true;
      File? imageFile = selectedImage.value.isNotEmpty
          ? File(selectedImage.value)
          : null;
      // if (selectedImage.value.isNotEmpty){
      //   return File(selectedImage.value);
      // }
      // else{
      //   return null;
      // }

      final result = await _repo.update(
        name: nameController.text,
        phone: phoneController.text,
        imageFile: imageFile,
      );

      if (result != null) {
        Get.snackbar(
          "Success",
          "Profile updated successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Update Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
