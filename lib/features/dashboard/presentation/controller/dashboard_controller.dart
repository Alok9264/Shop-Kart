import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  var currentIndex = 0.obs;

  final PageController pageController = PageController();

  void updateIndex(int index) {
    currentIndex.value = index;
  }

  void animateToTab(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // @override
  // void onInit() {
  //   super.onInit();
  //
  //   final tabIndex = Get.arguments ?? 0;
  //
  //   currentIndex.value = tabIndex;
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     pageController.jumpToPage(tabIndex);
  //   });
  // }
}
