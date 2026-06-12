import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/features/splash/presentation/controller/splash_controller.dart';

class SplashPage extends GetWidget<SplashController> {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Shop Kart",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            CircularProgressIndicator(color: Colors.black,)
          ],
        ),
      ),
    );
  }
}
