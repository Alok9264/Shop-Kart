import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_to_cart_controller.dart';

class AddToCartPage extends GetWidget<AddToCartController> {
  const AddToCartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Center(
          child: controller.isLoading.value
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 20),
                    Text("Adding product to cart..."),
                  ],
                )
              : Icon(Icons.check_circle, color: Colors.green, size: 100),
        );
      }),
    );
  }
}
