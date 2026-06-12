import 'package:get/get.dart';
import '../../data/model/all_address_model.dart';
import '../../data/repo/all_address_repo.dart';

class AllAddressController extends GetxController {
  final AllAddressRepo _repository;

  AllAddressController(this._repository);

  var addressList = <AllAddressModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getAddresses();
  }

  Future<void> getAddresses() async {
    try {
      isLoading(true);

      var data = await _repository.getAddress();

      if (data.isNotEmpty) {
        addressList.assignAll(data);
      } else {
        addressList.clear();
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load addresses: ${e.toString()}",
      );
    } finally {
      isLoading(false);
    }
  }
}
