import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Login_Controller.dart';
import 'package:pas_mobile_11pplg2_07/routes/app_routes.dart';
import 'package:pas_mobile_11pplg2_07/theme/app_color.dart';
import 'package:pas_mobile_11pplg2_07/widget/Button_Widget.dart';
import 'package:pas_mobile_11pplg2_07/widget/Text_Field_Widget.dart';

class RegisterPages extends StatelessWidget {
  RegisterPages({super.key});
  final Controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutrallight,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryblue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Silakan daftar untuk melanjutkan",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.neutralgraymedium,
                  ),
                ),

                const SizedBox(height: 25),

                TextfieldsWidget(
                  label: "Username",
                  prefixIcon: const Icon(Icons.person),
                  controller: Controller.username,
                ),
                const SizedBox(height: 20),

                TextfieldsWidget(
                  label: "Password",
                  prefixIcon: const Icon(Icons.lock),
                  obscureText: true,
                  controller: Controller.password,
                ),
                const SizedBox(height: 20),

                TextfieldsWidget(
                  label: "Full Name",
                  prefixIcon: const Icon(Icons.badge),
                  controller: Controller.FullName,
                ),
                const SizedBox(height: 20),

                TextfieldsWidget(
                  label: "Email",
                  prefixIcon: const Icon(Icons.email),
                  controller: Controller.Email,
                ),
                const SizedBox(height: 30),

                ButtonWidget(
                  text: "Daftar",
                  backgroundcolor: AppColor.primaryblue,
                  textcolor: AppColor.neutrallight,
                  onPressed: () {
                    Controller.register();
                  },
                ),

                const SizedBox(height: 18),

                GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.login),
                  child: Text(
                    "Sudah punya akun? Login",
                    style: TextStyle(
                      color: AppColor.primaryblue,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
