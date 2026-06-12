import 'dart:convert';
import 'package:get/get.dart';
import '../../../../../core/network/services/home_service.dart';
import '../model/all_categories_models.dart';

abstract class AllCategoriesRepo {
  Future<List<CategoryModel>> getCategories();
}

class AllCategoriesRepoImpl extends AllCategoriesRepo {
  final api = Get.find<HomeService>();

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await api.callGetApi("admin/category/all");

    if (response == null) {
      throw Exception("No response from API");
    }

    final data = jsonDecode(response);

    if (data["success"] == true) {
      return (data["data"] as List).map((e) => CategoryModel.fromJson(e)).toList();
    }

    return [];
  }
}
