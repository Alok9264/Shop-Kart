import 'package:get/get.dart';
import '../presentaion/controller/otp_verify_controller.dart';

class OtpVarifyBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>OtpVerifyController());
  }
}