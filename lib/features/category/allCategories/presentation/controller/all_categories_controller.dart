import 'package:get/get.dart';
import '../../data/model/all_categories_models.dart';
import '../../data/repo/all_categories_repo.dart';

class AllCategoriesController extends GetxController {
  final AllCategoriesRepo repo;

  AllCategoriesController(this.repo);

  var categoryList = <CategoryModel>[].obs;

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getCategories();
  }

  Future<void> getCategories() async {
    try {
      isLoading.value = true;

      final data = await repo.getCategories();

      categoryList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
