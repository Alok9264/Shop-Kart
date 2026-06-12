import 'dart:convert';

import 'package:get/get.dart';
import 'package:shop_kart/core/network/services/home_service.dart';
import 'package:shop_kart/features/allProducts/data/model/app_product_model.dart';

import '../model/all_address_model.dart';

abstract class AllAddressRepo {
  Future<List<AllAddressModel>> getAddress();
}

class AllAddressRepoImpl extends AllAddressRepo {
  final _api = Get.find<HomeService>();

  @override
  Future<List<AllAddressModel>> getAddress() async {
    var response = await _api.callGetApi("web/address/all");

    if (response == null) {
      throw Exception("No response from postman api");
    }

    final data = jsonDecode(response);

    if (data is Map<String, dynamic> && data.containsKey('addresses')) {
      final List<dynamic> addressList = data['addresses'];
      return addressList.map((json) => AllAddressModel.fromJson(json)).toList();
    }

    if (data is List) {
      return data.map((json) => AllAddressModel.fromJson(json)).toList();
    }

    throw Exception("Unexpected data format: ${data.runtimeType}. Content: $data");
  }
}
