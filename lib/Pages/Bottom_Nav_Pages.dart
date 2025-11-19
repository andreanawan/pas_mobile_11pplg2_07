import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Bottom_Nav_Controller.dart';
import 'package:pas_mobile_11pplg2_07/theme/app_color.dart';

class BottomNavPages extends StatelessWidget {
  BottomNavPages({super.key});
  final Controller = Get.find<BottomNavController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(
            Controller.title[Controller.CurrentIndex.value],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColor.neutrallight,
            ),
          ),
          backgroundColor: AppColor.primaryblue,
          automaticallyImplyLeading: false,
          elevation: 2,
          centerTitle: false,
        ),
        body: Controller.pages[Controller.CurrentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColor.primaryblue,
          elevation: 5,
          onTap: Controller.changeIndex,
          selectedItemColor: AppColor.neutrallight,
          unselectedItemColor: AppColor.neutralgraymedium,
          currentIndex: Controller.CurrentIndex.value,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag),
              label: "Product",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark),
              label: "Bookmark",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}
