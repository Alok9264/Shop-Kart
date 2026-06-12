import 'package:get/get.dart';
import '../../profile/presentation/controller/profile_controller.dart';
import '../presentation/controller/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => ProfileController());
  }
}
