import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Bottom_Nav_Controller.dart';

class BottomnavBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<BottomNavController>(() => BottomNavController());
  }
  
}