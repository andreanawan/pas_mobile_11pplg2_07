import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Login_Controller.dart';
import 'package:pas_mobile_11pplg2_07/Routes/App_routes.dart';
import 'package:pas_mobile_11pplg2_07/widget/Button_Widget.dart';
import 'package:pas_mobile_11pplg2_07/widget/Text_Field_Widget.dart';
import 'package:pas_mobile_11pplg2_07/theme/App_Color.dart';

class LoginPages extends StatelessWidget {
  LoginPages({super.key});
  final Controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 380,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 35),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 3,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline,
                    size: 65, color: Colors.blueAccent),
                const SizedBox(height: 15),
                const Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Masukkan Ussername dan Password Anda",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 25),

                TextfieldsWidget(
                  label: "Username",
                  prefixIcon: const Icon(Icons.person, color: Colors.blueAccent),
                  controller: Controller.username,
                ),

                const SizedBox(height: 18),

                TextfieldsWidget(
                  label: "Password",
                  prefixIcon: const Icon(Icons.lock, color: Colors.blueAccent),
                  obscureText: true,
                  controller: Controller.password,
                ),

                const SizedBox(height: 28),

                Obx(
                  () => Controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          child: ButtonWidget(
                            text: "Login",
                            textcolor: Colors.white,
                            backgroundcolor: AppColor.primaryblue,
                            onPressed: () {
                              Controller.login();
                            },
                          ),
                        ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ButtonWidget(
                    text: "Daftar",
                    textcolor: AppColor.primaryblue,
                    backgroundcolor: Colors.white,
                    onPressed: () {
                      Get.toNamed(AppRoutes.register);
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