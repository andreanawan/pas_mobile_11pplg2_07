import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Login_Controller.dart';
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<LoginController>(() => LoginController());
  }
  
}