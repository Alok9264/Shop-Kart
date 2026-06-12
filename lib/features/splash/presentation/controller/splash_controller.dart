import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_kart/core/routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    _navigate();
    super.onInit();
  }

   void _navigate() {
    Future.delayed(Duration(seconds: 5), () async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      print("Token : $token");

      if (token != null && token.isNotEmpty) {
        Get.offNamed(AppPages.dashboard);
      } else {
        Get.offNamed(AppPages.login);
      }
    });


  }
}
