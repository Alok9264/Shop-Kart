import 'dart:convert';

import 'package:get/get.dart';
import 'package:shop_kart/core/network/services/home_service.dart';
import 'package:shop_kart/features/allProducts/data/model/app_product_model.dart';

abstract class AllProductRepo {
  Future<List<AllProductModel>> getProducts();
}

class AllProductRepoImpl extends AllProductRepo {
  final _api = Get.find<HomeService>();

  @override
  Future<List<AllProductModel>> getProducts() async {
    var response = await _api.callGetApi("admin/product/all");

    if (response == null) {
      throw Exception("No response from postman api");
    }

    final data = jsonDecode(response);

    if (data is Map<String, dynamic> && data.containsKey('data')) {
      final List<dynamic> productList = data['data'];
      return productList.map((json) => AllProductModel.fromJson(json)).toList();
    }

    if (data is List) {
      return data.map((json) => AllProductModel.fromJson(json)).toList();
    }

    throw Exception("Unexpected data format: ${data.runtimeType}");
  }
}
