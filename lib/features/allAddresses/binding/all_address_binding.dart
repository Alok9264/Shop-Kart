import 'package:get/get.dart';
import '../data/repo/all_address_repo.dart';
import '../presentation/controller/all_addres_controller.dart';

class AllAddressBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AllAddressRepo>(() => AllAddressRepoImpl());
    Get.lazyPut(() => AllAddressController(Get.find<AllAddressRepo>()));
  }
}