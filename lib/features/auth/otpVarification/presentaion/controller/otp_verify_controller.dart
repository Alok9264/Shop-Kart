import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/core/network/services/home_service.dart';
import 'package:shop_kart/core/routes/app_pages.dart';

class OtpVerifyController extends GetxController {
  final api = Get.find<HomeService>();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      email.value = Get.arguments;
      print(email);
    }

    debugPrint("Arguments: ${Get.arguments}");
  }

  var email = "".obs;
  final otpController = TextEditingController();
  var isLoading = false.obs;

  Future<void> verifyOTP() async {
    try {
      isLoading.value = true;

      final response = await api.callPostAPi(
        "register/verifyotp",
        request: {
          "email": email.value.trim(),
          "otp": otpController.text.trim(),
        },
      );

      print("API RESPONSE: $response");

      if (response != null) {
        final data = jsonDecode(response);
        if (data["success"] == true) {
          Get.snackbar("Success", "Email verified!");
          Get.toNamed(AppPages.login);
        } else {
          Get.snackbar("Error", data["message"] ?? "Invalid OTP");
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
}
