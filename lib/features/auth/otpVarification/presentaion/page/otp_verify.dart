import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/otp_verify_controller.dart';

class OtpVerificationPage extends GetWidget<OtpVerifyController> {
  const OtpVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.tealAccent.shade200,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Get.back();
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 20),
              Icon(
                Icons.email_outlined,
                size: Get.size.height * .1,
                color: Colors.teal,
              ),
              SizedBox(height: 10),
              Obx(
                () => Text(
                  "Verify your email ${controller.email}",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
              ),
              SizedBox(height: 30),

              TextFormField(
                controller: controller.otpController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: "Otp",
                  prefixIcon: Icon(Icons.output),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              Obx(() {
                if (controller.isLoading.value) {
                  return CircularProgressIndicator();
                } else {
                  return ElevatedButton(
                    onPressed: () {
                      print("Button Clicked!");
                      controller.verifyOTP();
                    },
                    child: Text("Login"),
                  );
                }
              }),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Resend Code",
                  style: TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
