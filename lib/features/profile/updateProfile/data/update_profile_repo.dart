import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';

import '../../../../core/network/services/home_service.dart';

abstract class UpdateProfileRepo {
  Future<String?> update({
    required String name,
    required String phone,
    File? imageFile,
  });
}

class UpdateProfileRepoImpl extends UpdateProfileRepo {
  HomeService get _api => Get.find<HomeService>();

  @override
  Future<String?> update({
    required String name,
    required String phone,
    File? imageFile,
  }) async {
    try {
      Map<String, File>? files;
      if (imageFile != null) {
        files = {'profileImg': imageFile};
      }

      final response = await _api.callMultiPartRequest(name, phone, files);

      if (response != null) {
        log(response);
        return response;
      } else {
        throw Exception("error: Failed to update profile");
      }
    } catch (e) {
      log("Error : $e");
      rethrow;
    }
  }
}
