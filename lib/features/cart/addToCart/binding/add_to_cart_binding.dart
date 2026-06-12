import 'package:get/get.dart';

import '../data/repo/add_to_cart_repo.dart';
import '../presentation/controller/add_to_cart_controller.dart';

class AddToCartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddToCartRepo>(() => AddToCartRepoImpl());
    Get.lazyPut(() => AddToCartController(Get.find<AddToCartRepo>()));
  }
}
