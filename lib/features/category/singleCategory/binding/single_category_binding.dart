import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../data/repo/single_category_repo.dart';
import '../presentation/controller/single_category_controller.dart';

class SingleCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SingleCategoryRepo>(() => SingleCategoryRepoImpl());
    Get.lazyPut(() => SingleCategoryController(Get.find<SingleCategoryRepo>()));
  }
}
