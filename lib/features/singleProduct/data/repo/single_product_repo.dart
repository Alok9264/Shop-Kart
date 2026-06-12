import 'dart:convert';

import 'package:get/get.dart';

import '../../../../core/network/services/home_service.dart';
import '../model/single_product_model.dart';

abstract class SingleProductRepo {
  Future<SingleProductModel> getSingleProduct(String id);
}

class SingleProductRepoImpl extends SingleProductRepo {
  final api = Get.find<HomeService>();

  @override
  Future<SingleProductModel> getSingleProduct(String id) async {
    var response = await api.callGetApi("admin/product/$id");

    if (response == null) {
      throw Exception("No response from API");
    }

    final data = jsonDecode(response);


    if (data['success'] == true) {
      final productJson = data['data'];

      return SingleProductModel.fromJson(productJson);
    }

    throw Exception("Failed to fetch product");
  }
}
