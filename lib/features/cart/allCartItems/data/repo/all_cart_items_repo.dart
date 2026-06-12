import 'dart:convert';

import 'package:get/get.dart';
import 'package:shop_kart/features/cart/allCartItems/data/model/all_cart_items_model.dart';

import '../../../../../core/network/services/home_service.dart';

abstract class AllCartItemsRepo {
  Future<List<AllCartItemsModel>> getCartItems();

  Future<bool> deleteCartItems();
  Future<bool> deleteSingleItems(dynamic itemId);
}

class AllCartItemsRepoImpl extends AllCartItemsRepo {
  final api = Get.find<HomeService>();

  //Get All Cart Items......................................................
  @override
  Future<List<AllCartItemsModel>> getCartItems() async {
    final response = await api.callGetApi("web/cart/all");

    if (response == null) {
      throw Exception("No response from API");
    }

    final data = jsonDecode(response) as Map;

    if (data['success'] == true && data.containsKey("data")) {
      final List<dynamic> cartList = data['data'];
      return cartList.map((e) => AllCartItemsModel.fromJson(e)).toList();
    }

    throw Exception(data['message'] ?? "Failed to fetch cart");
  }

  //Delete All Cart Items......................................................
  @override
  Future<bool> deleteCartItems() async {
    final response = await api.callDeleteApi("web/cart/clear");
    return response;
  }

  //Delete Single Cart Items...................................................
  @override
  Future<bool> deleteSingleItems(dynamic itemId) async {
    final response = await api.callDeleteApi("web/cart/delete/$itemId");
    return response;
  }
}
