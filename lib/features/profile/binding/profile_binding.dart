import 'package:get/get.dart';
import 'package:shop_kart/features/profile/data/repo/profile_repository.dart';
import '../presentation/controller/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileController());
  }
}
