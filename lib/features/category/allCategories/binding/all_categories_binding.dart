import 'package:get/get.dart';
import '../data/repo/all_categories_repo.dart';
import '../presentation/controller/all_categories_controller.dart';

class AllCategoriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllCategoriesRepo>(() => AllCategoriesRepoImpl());
    Get.lazyPut(() => AllCategoriesController(Get.find<AllCategoriesRepo>()));
  }
}
