
import 'package:get/get_navigation/get_navigation.dart';
import 'package:pas_mobile_11pplg2_07/Bindings/BottomNav_Binding.dart';
import 'package:pas_mobile_11pplg2_07/Bindings/Login_Binding.dart';
import 'package:pas_mobile_11pplg2_07/Bindings/Splash_Binding.dart';
import 'package:pas_mobile_11pplg2_07/Bindings/Tv_Show_Binding.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Bookmark_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Bottom_Nav_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Profile_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Register_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Splash_Page.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Tv_Show_Pages.dart';
import 'package:pas_mobile_11pplg2_07/Routes/App_routes.dart';
import 'package:pas_mobile_11pplg2_07/Pages/Login_Pages.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => LoginPages(), binding: LoginBinding()),
    GetPage(name: AppRoutes.bottomNav, page: () => BottomNavPages(), binding: BottomnavBinding()),
    GetPage(name: AppRoutes.tvshow, page: () => TvShowPages(), binding: TvShowBinding()),
    GetPage(name: AppRoutes.splash, page: () => SplashPages(), binding: SplashBinding()),
    GetPage(name: AppRoutes.register, page: () => RegisterPages(),),
    GetPage(name: AppRoutes.bookmark, page: () => BookmarkPages(),),
    GetPage(name: AppRoutes.profile, page: () => ProfilePages(),),

  ];
}