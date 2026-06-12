import 'package:get/get.dart';
import 'package:shop_kart/features/cart/allCartItems/data/repo/all_cart_items_repo.dart';
import '../presentation/controller/all_cart_items_controller.dart';

class AllCartItemsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllCartItemsRepo>(() => AllCartItemsRepoImpl());
    Get.lazyPut(() => AllCartItemsController(Get.find<AllCartItemsRepo>()));
  }
}
