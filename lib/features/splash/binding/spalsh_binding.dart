import 'package:get/get.dart';
import 'package:shop_kart/features/splash/presentation/controller/splash_controller.dart';

class SpalshBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>SplashController());
  }
}