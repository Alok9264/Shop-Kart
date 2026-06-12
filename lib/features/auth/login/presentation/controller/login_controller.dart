import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/core/routes/app_pages.dart';
import '../../data/repo/login_repository.dart';

class LoginController extends GetxController {
  LoginRepository _repo;

  LoginController(this._repo);

  final loginFormKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  void clearControllers(){
    emailController.clear();
    passwordController.clear();
  }

  void validateForm() {
    if (loginFormKey.currentState!.validate()) {
      loginUser(emailController.text, passwordController.text);
    }
  }

  Future<void> loginUser(String email, String password) async {
    try {
      isLoading.value = true;
      final result = await _repo.login(email, password);

      if (result != null) {
        Get.snackbar("Success", "Login Successful!");
        Get.offNamed(AppPages.dashboard,arguments: emailController.text);
      } else {
        Get.snackbar("Error", "Invalid Credentials");
      }
    } finally {
      isLoading.value = false;
    }
  }
}
