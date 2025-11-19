import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Bookmark_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Profile_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Tv_Show_Pages.dart';

class BottomNavController extends GetxController {
  final CurrentIndex = 0.obs;
  final pages = [TvShowPages(), BookmarkPages(), ProfilePages()];
  final title = ["Product Pages", "Bookmark Pages", "Profile Pages"];
  void changeIndex(int i) => CurrentIndex.value = i;
}