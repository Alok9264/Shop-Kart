import 'dart:convert';

import 'package:get/get.dart';

import '../../../../../core/network/services/home_service.dart';
import '../model/single_category_model.dart';

abstract class SingleCategoryRepo {
  Future<SingleCategoryModel> getSingleCategory(String id);
}

class SingleCategoryRepoImpl extends SingleCategoryRepo {
  final api = Get.find<HomeService>();

  @override
  Future<SingleCategoryModel> getSingleCategory(String id) async {
    final response = await api.callGetApi("admin/category/$id");

    if (response == null) {
      throw Exception("No response received");
    }


    final data = jsonDecode(response);

    if (data["success"] == true) {
      return SingleCategoryModel.fromJson(data["data"]);
    }

    throw Exception("Failed to load category");
  }
}
