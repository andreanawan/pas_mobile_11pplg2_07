import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_07/Models/Login_Model.dart';
import 'package:pas_mobile_11pplg2_07/Models/Register_Model.dart';
import 'package:pas_mobile_11pplg2_07/Network/Network_API.dart';
import 'package:pas_mobile_11pplg2_07/Routes/App_routes.dart';
import 'package:pas_mobile_11pplg2_07/theme/app_color.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController{
  final username = TextEditingController();
  final password = TextEditingController();
  final FullName = TextEditingController();
  final Email = TextEditingController();

  var loginResponse = Rxn<LoginModel>();
  var registerResponse = Rxn<RegisterModel>();
  var isLoading = false.obs;

  void login() async {
    final usernameToString = username.text.trim();
    final passwordToString = password.text.trim();
    print("Username : ${usernameToString}");
    print("Password : ${passwordToString}");

    final url = Uri.parse("${NetworkApi.BASE_URL}/api/latihan/login");

    try {
      isLoading.value = true;

      final res = await http.post(
        url,
        body: {"username": usernameToString, "password": passwordToString},
      );

      if (res.statusCode == 200) {
        final LoginModel loginModel = LoginModelFromJson(res.body);
        loginResponse.value = loginModel;
        print("login status : ${loginModel.status}");
        if (loginModel.status == true) {
          final pref = await SharedPreferences.getInstance();
          pref.setString("token", loginModel.message.toString());

          Get.snackbar(
            "Login Pages",
            loginModel.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColor.secondarygreen,
            colorText: AppColor.neutrallight,
          );

          Get.offNamed(AppRoutes.bottomNav);
        } else {
          Get.snackbar(
            "login",
            loginModel.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColor.secondaryred,
            colorText: AppColor.neutrallight,
          );
        }
      } else {
        Get.snackbar(
          "Login Pages",
          "Login Gagal: Status ${res.statusCode}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.secondaryred,
          colorText: AppColor.neutrallight,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Login Pages",
        "Koneksi Gagal",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.secondaryred,
        colorText: AppColor.neutrallight,
      );
      print("Error Login: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void register() async {
    final usernameTs = username.text.trim();
    final passwordTs = password.text.trim();
    final fullNameTs = FullName.text.trim();
    final emailTs = Email.text.trim();

    final url = Uri.parse("${NetworkApi.BASE_URL}/api/latihan/register-user");

    try {
      isLoading.value = true;

      final res = await http.post(
        url,
        body: {
          "username": usernameTs,
          "password": passwordTs,
          "full_name": fullNameTs,
          "email": emailTs,
        },
      );

      if (res.statusCode == 200) {
        final RegisterModel registerModel = RegisterModelFromJson(res.body);
        registerResponse.value = registerModel;

        if (registerModel.status == true) {
          Get.snackbar(
            "Register Pages",
            registerModel.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColor.secondarygreen,
            colorText: AppColor.neutrallight,
          );

          username.clear();
          password.clear();
          isLoading.value = false;
          Get.offNamed(AppRoutes.login);
        } else {
          Get.snackbar(
            "Register Pages",
            registerModel.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColor.secondaryred,
            colorText: AppColor.neutrallight,
          );
        }
      } else {
        Get.snackbar(
          "Register Pages",
          "Register Gagal: Status ${res.statusCode}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.secondaryred,
          colorText: AppColor.neutrallight,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Register Pages",
        "Koneksi Gagal",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.secondaryred,
        colorText: AppColor.neutrallight,
      );
      print("Error Login: $e");
    } finally {
      isLoading.value == false;
    }
  }

  void logout() async {
    final pref = await SharedPreferences.getInstance();
    pref.remove("token");
    Get.snackbar(
      "Information",
      "Logout successfuly",
      backgroundColor: AppColor.secondarygreen,
      colorText: AppColor.neutrallight,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
    Get.offAllNamed(AppRoutes.login);
  }
}