import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/core/routes/app_pages.dart';

import '../../data/repository/register_repo.dart';

class RegisterController extends GetxController {
  RegisterRepo _repo;

  RegisterController(this._repo);

  final registerFormKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isLoading = false.obs;

  void clearControllers() {
    emailController.clear();
    passwordController.clear();
  }

  void validateForm() {
    if (registerFormKey.currentState!.validate()) {
      registerUser(emailController.text, passwordController.text);
    }
  }

  Future<void> registerUser(String email, String password) async {
    try {
      isLoading.value = true;
      final result = await _repo.register(email, password);
      if (result) {
        Get.snackbar(
          "Success",
          "OTP sent to your email: $email",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
        );
        Get.toNamed(AppPages.verifyOTP, arguments: emailController.text);
      } else {
        Get.snackbar(
          "Error",
          "Email already registered.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
        );
      }
    } finally {
      isLoading.value = false;
    }
  }
}
