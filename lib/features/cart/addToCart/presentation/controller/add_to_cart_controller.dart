import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/routes/app_pages.dart';

import '../../../allCartItems/presentation/controller/all_cart_items_controller.dart';
import '../../data/repo/add_to_cart_repo.dart';

class AddToCartController extends GetxController {
  final AddToCartRepo _repo;

  AddToCartController(this._repo);

  var isLoading = false.obs;
  late String productId;
  late int quantity;

  @override
  void onInit() {
    super.onInit();
    final data = Get.arguments;
    productId = data["productId"];
    quantity = data["quantity"];
    addToCart();
  }

  Future<void> addToCart() async {
    try {
      isLoading.value = true;
      final result = await _repo.addToCart(productId, quantity);
      if (result) {
        Get.snackbar(
          "Success",
          "Product added to cart",
          backgroundColor: Colors.green.withOpacity(0.1),
        );
        await Get.find<AllCartItemsController>().getCartItems();
        Get.offNamed(AppPages.allCartItems);
      } else {
        Get.snackbar(
          "Error",
          "Cannot add to cart",
          backgroundColor: Colors.red.withOpacity(0.1),
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
