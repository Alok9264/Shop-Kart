import 'package:get/get.dart';

import '../../data/model/single_product_model.dart';
import '../../data/repo/single_product_repo.dart';

class SingleProductController extends GetxController {
  final SingleProductRepo repository;

  SingleProductController(this.repository);

  var isLoading = false.obs;
  var itemId = "".obs;
  Rxn<SingleProductModel> product = Rxn<SingleProductModel>();

  @override
  void onInit() {
    super.onInit();
    itemId.value = Get.arguments;
    getProduct();
  }

  Future<void> getProduct() async {
    try {
      isLoading(true);

      final response = await repository.getSingleProduct(itemId.value);

      product.value = response;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

}
