import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Splash_Controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<SplashController>(() => SplashController());
  }
  
}