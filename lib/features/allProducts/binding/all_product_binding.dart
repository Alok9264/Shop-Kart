import 'package:get/get.dart';
import 'package:shop_kart/features/allProducts/data/repo/all_product_repo.dart';
import 'package:shop_kart/features/allProducts/presentation/controller/all_product_controller.dart';


class AllProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllProductRepo>(() => AllProductRepoImpl());
    Get.lazyPut(() => AllProductController(Get.find<AllProductRepo>()));

  }
}
