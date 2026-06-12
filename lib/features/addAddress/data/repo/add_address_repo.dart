import 'dart:convert';

import 'package:shop_kart/core/network/services/home_service.dart';

import '../model/add_address_model.dart';

abstract class AddAddressRepo {
  Future<AddAddressResponse?> addAddress(AddAddressModel address);}

class AddAddressRepoImpl extends AddAddressRepo {
  final HomeService _api = HomeService();

  @override
  Future<AddAddressResponse?> addAddress(AddAddressModel address) async {
    final responseBody = await _api.callPostAPi(
      'address/add',
      request: address.toJson(),
    );

    if (responseBody != null) {
      return AddAddressResponse.fromJson(jsonDecode(responseBody));
    }
    return null;
  }
}
