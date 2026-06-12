import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/network/services/home_service.dart';
import '../../../allProducts/data/model/app_product_model.dart';

class HomeController extends GetxController {
  final HomeService _apiService = HomeService();
  final PageController pageController = PageController();

  var productList = <AllProductModel>[].obs;
  var isLoading = true.obs;
  var currentPage = 0.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    fetchBanners();
  }

  Future<void> fetchBanners() async {
    try {
      isLoading(true);
      var response = await _apiService.callGetApi("admin/product/all");

      if (response != null) {
        final Map<String, dynamic> decodedData = json.decode(response);

        List images = decodedData['data'];

        productList.assignAll(
          images.map((json) => AllProductModel.fromJson(json)).toList(),
        );
        _startAutoPlay();
      }
    } catch (e) {
      debugPrint("Slider Error: $e");
    } finally {
      isLoading(false);
    }
  }

  List<String> get sliderImages => productList
      .where((p) => p.images.isNotEmpty)
      .map((p) => p.images.first)
      .toList();

  void _startAutoPlay() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (sliderImages.isNotEmpty) {
        int next = (currentPage.value + 1) % sliderImages.length;
        pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
