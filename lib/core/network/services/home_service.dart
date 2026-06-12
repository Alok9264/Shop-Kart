import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as api;
import 'package:shared_preferences/shared_preferences.dart';

class HomeService extends GetxService {
  final apiBaseUrl = "ecommerce-api.finzopay.online";

  //Get Api.......................................................
  Future<String?> callGetApi(
    String endPoint, {
    Map<String, String>? request,
  }) async {
    var url = Uri.https(apiBaseUrl, "api/$endPoint");

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var header = {'Authorization': 'Bearer $token'};
    final response = await api.get(url, headers: header);

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  //Post Api......................................................
  Future<dynamic> callPostAPi(
    String endPoint, {
    Map<String, dynamic>? request,
  }) async {
    var url = Uri.https(apiBaseUrl, "api/web/$endPoint");
    ////////////////////////////////////////////////////////////////////////////
    Future<String?> getToken() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString('token');
    }

    String? token = await getToken();
    ////////////////////////////////////////////////////////////////////////////
    final response = await api.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        ////////////////////////////////////////////////////////////////////////
        'Authorization': 'Bearer $token',
        ////////////////////////////////////////////////////////////////////////
      },
      body: jsonEncode(request),
    );

    print("Status: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.body;
    } else {
      var data = jsonDecode(response.body);
      if (data is Map && data.containsKey("message")) {
        Get.snackbar("Error", data['message'], backgroundColor: Colors.red);
      }
    }
  }

  //Update API...................................................
  Future<String?> callMultiPartRequest(
    // String endPoint,
    String name,
    String phone,
    Map<String, File>? files,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    print(token);

    String method = "PATCH";
    var url = Uri.https(apiBaseUrl, "api/web/user/profile");
    print("Current URL: $url");

    var request = api.MultipartRequest(method, url);

    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });

    request.fields['name'] = name;
    request.fields['mobile'] = phone;
    if (files != null) {
      for (var entry in files.entries) {
        request.files.add(
          await api.MultipartFile.fromPath(
            entry.key,
            entry.value.path,
            contentType: api.MediaType.parse("image/jpg"),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await api.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      return response.body;
    } else {
      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      return null;
    }
  }

  //Delete API.........................................................
  Future<bool> callDeleteApi(String endPoint) async {
    var url = Uri.https(apiBaseUrl, "api/$endPoint");

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var header = {'Authorization': 'Bearer $token'};
    final response = await api.delete(url, headers: header);
    print("DELETE URL: $url");
    print("DELETE BODY: ${response.body}");

    if (response.statusCode == 200) {
      return true;
    }
    throw Exception('Failed to delete: ${response.statusCode}');
  }
}
