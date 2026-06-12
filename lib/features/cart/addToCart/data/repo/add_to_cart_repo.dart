import 'dart:convert';

import 'package:get/get.dart';

import '../../../../../core/network/services/home_service.dart';

abstract class AddToCartRepo {
  Future<bool> addToCart(String productId, int quantity);
}

class AddToCartRepoImpl extends AddToCartRepo {
  HomeService get _api => Get.find<HomeService>();

  @override
  Future<bool> addToCart(String productId, int quantity) async {
    var response = await _api.callPostAPi(
      "cart/add",

      request: {"productId": productId, "quantity": quantity},
    );

    print("cart Repo response : $response");

    if (response != null) {
      var data = jsonDecode(response);

      if (data["success"] == true ||
          data["message"] == "Cart updated successfully") {
        return true;
      }
    }

    return false;
  }
}
