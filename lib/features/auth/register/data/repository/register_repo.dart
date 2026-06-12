import 'dart:convert';

import 'package:get/get.dart';
import 'package:shop_kart/core/network/services/home_service.dart';

abstract class RegisterRepo {
  Future<bool> register(String email, String password);
}

class RegisterRepositoryImpl extends RegisterRepo {
  HomeService get _api => Get.find<HomeService>();

  @override
  Future<bool> register(String email, String password) async {
    var response = await _api.callPostAPi(
      "register/sendotp",
      request: {"email": email, "password": password},
    );
    print("register Repro response : $response");

    if (response != null) {
      var data = jsonDecode(response);
      if (data["success"]==true){
        return true;
      }
    }
    return false;
  }
}
