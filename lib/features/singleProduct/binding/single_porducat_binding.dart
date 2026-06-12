import 'package:get/get.dart';
import 'package:shop_kart/features/singleProduct/data/repo/single_product_repo.dart';
import 'package:shop_kart/features/singleProduct/presentation/controller/single_product_controller.dart';

class SinglePorducatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SingleProductRepo>(() => SingleProductRepoImpl());
    Get.lazyPut(() => SingleProductController(Get.find<SingleProductRepo>()));
  }
}
