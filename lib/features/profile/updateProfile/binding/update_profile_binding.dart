import 'package:get/get.dart';
import 'package:shop_kart/features/profile/data/repo/profile_repository.dart';
import 'package:shop_kart/features/profile/updateProfile/data/update_profile_repo.dart';
import 'package:shop_kart/features/profile/updateProfile/presentation/controller/update_profile_controller.dart';

class UpdateProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpdateProfileRepo>(() => UpdateProfileRepoImpl());
    Get.lazyPut(() => UpdateProfileController(Get.find<UpdateProfileRepo>()));
  }
}
