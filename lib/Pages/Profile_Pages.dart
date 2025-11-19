import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pas_mobile_11pplg2_07/theme/app_color.dart';
import 'package:pas_mobile_11pplg2_07/widget/Button_Widget.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Login_Controller.dart';

class ProfilePages extends StatelessWidget {
  ProfilePages({super.key});
  final controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundImage: NetworkImage(
                    "https://",
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  "Andrean Awan N",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primarydark,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "andreanawan634@gmail.com",
                  style: TextStyle(fontSize: 16, color: AppColor.primarydark),
                ),

                SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ButtonWidget(
                    text: "Logout",
                    backgroundcolor: AppColor.secondaryred,
                    textcolor: AppColor.neutrallight,
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          title: Text("Confirm Logout"),
                          content: Text("Kamu yakin ingin logout?"),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: Text("Tidak"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                controller.logout();
                              },
                              child: Text("Iya"),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
