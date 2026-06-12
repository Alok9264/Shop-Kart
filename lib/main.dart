import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/network/services/home_service.dart';
import 'core/routes/app_pages.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(HomeService());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Flutter Demo",
      getPages: AppPages.pages,
      debugShowCheckedModeBanner: false,
    );
  }
}
