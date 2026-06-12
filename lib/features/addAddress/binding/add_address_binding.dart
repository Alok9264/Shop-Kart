import 'package:get/get.dart';
import 'package:shop_kart/features/addAddress/presentation/controller/add_address_controller.dart';
import '../data/repo/add_address_repo.dart';

class AddAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddAddressRepoImpl());
    Get.lazyPut(() => AddAddressController(repository: Get.find<AddAddressRepoImpl>(),
    ));
  }
}
