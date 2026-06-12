import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_kart/core/network/services/home_service.dart';

abstract class LoginRepository {
  Future<String?> login(String email, String password);
}

class LoginRepositoryImpl extends LoginRepository {
  HomeService get _api => Get.find<HomeService>();

  @override
  Future<String?> login(String email, String password) async {
    var response = await _api.callPostAPi(
      "user/login",
      request: {"email": email, "password": password},
    );
    print("response : $response");

    if (response != null) {
      var data = jsonDecode(response);
      String token = data["token"];
      print("token : $token");

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);

      return token;
    }
    return null;
  }
}
