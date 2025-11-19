import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Tv_Show_Controller.dart';

class TvShowBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<TvShowController>(() => TvShowController());
  }
  
}