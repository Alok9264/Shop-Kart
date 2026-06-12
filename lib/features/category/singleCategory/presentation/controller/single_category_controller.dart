import 'package:get/get.dart';

import '../../data/model/single_category_model.dart';
import '../../data/repo/single_category_repo.dart';

class SingleCategoryController extends GetxController {
  final SingleCategoryRepo repo;

  SingleCategoryController(this.repo);

  Rxn<SingleCategoryModel> category = Rxn();

  var isLoading = false.obs;

  late String categoryId;

  @override
  void onInit() {
    super.onInit();

    categoryId = Get.arguments;

    getSingleCategory();
  }

  Future<void> getSingleCategory() async {
    try {
      isLoading.value = true;

      category.value = await repo.getSingleCategory(categoryId);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
