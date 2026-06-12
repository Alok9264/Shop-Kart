import 'package:get/get.dart';
import 'package:shop_kart/features/allProducts/data/model/app_product_model.dart';
import 'package:shop_kart/features/allProducts/data/repo/all_product_repo.dart';

class AllProductController extends GetxController {
  final AllProductRepo _repository;

  AllProductController(this._repository);

  var productList = <AllProductModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getAllProducts();
  }

  Future<void> getAllProducts() async {
    try {
      isLoading(true);
      var data = await _repository.getProducts();

      if (data.isNotEmpty) {
        productList.assignAll(data);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
