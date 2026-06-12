import 'package:get/get.dart';

import '../data/repository/register_repo.dart';
import '../presentation/controller/register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterRepo>(() => RegisterRepositoryImpl());
    Get.lazyPut(() => RegisterController(Get.find<RegisterRepo>()));
  }
}
