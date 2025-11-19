import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Login_Controller.dart';
import 'package:pas_mobile_11pplg2_07/theme/app_color.dart';
import 'package:pas_mobile_11pplg2_07/widget/Button_Widget.dart';

class ProfilePages extends StatelessWidget {
  ProfilePages({super.key});
  final Controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutrallight,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage: const NetworkImage(
                      "https://ui-avatars.com/api/?name=Andrean+Awan&background=0D8ABC&color=fff",
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "Andrean Awan N",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primarydark,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                Text(
                  "andreanawan634@gmail.com",
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColor.neutralgraymedium,
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ButtonWidget(
                    text: "Logout",
                    backgroundcolor: AppColor.secondaryred,
                    textcolor: AppColor.neutrallight,
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: const Text(
                            "Confirm Logout",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: const Text("Kamu yakin ingin logout?"),
                          actionsPadding:
                              const EdgeInsets.symmetric(horizontal: 20),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: const Text("Tidak"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Controller.logout();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor.secondaryred,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text("Iya"),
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
