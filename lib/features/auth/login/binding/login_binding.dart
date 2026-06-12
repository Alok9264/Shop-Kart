import 'package:get/get.dart';
import '../data/repo/login_repository.dart';
import '../presentation/controller/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginRepository>(() => LoginRepositoryImpl());
    Get.lazyPut(() => LoginController(Get.find<LoginRepository>()));
  }
}
