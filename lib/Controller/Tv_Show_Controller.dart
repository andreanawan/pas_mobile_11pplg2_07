import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_07/Database/Db_helper.dart';
import 'package:pas_mobile_11pplg2_07/Models/Tv_Show_model.dart';
import 'package:pas_mobile_11pplg2_07/Network/Network_API.dart';
import 'package:pas_mobile_11pplg2_07/theme/app_color.dart';


class TvShowController extends GetxController {
  var isloading = false.obs;
  var tvShowList = <TvshowModel>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchTvShow();
    fetchMarkTvShow();
  }
  
  Future<void> fetchTvShow() async {
    final url = Uri.parse("${NetworkApi.BASE_URL_PRODUCT}/TvShow");

    try {
      isloading.value = true;

      final res = await http.get(url);

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final List productData = data;

        tvShowList.assignAll(
          productData.map((e) => TvshowModel.fromJson(e)).toList(),
        );
      } else {
        Get.snackbar(
          "Informasi",
          "Gagal Mengambil Data",
          backgroundColor: AppColor.secondaryred,
          colorText: AppColor.neutrallight,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Informasi",
        e.toString(),
        backgroundColor: AppColor.secondaryred,
        colorText: AppColor.neutrallight,
      );
    } finally {
      isloading.value = false;
    }
  }
  
  final db = DBHelper();
  void markFavoriteProduct(int i) async {
    final findProduct = tvShowList[i];
    print("Data Product : ${findProduct}");

    await db.markProduct({
      'image': findProduct.image,
      'Name': findProduct.name.toString(),
      'genres': findProduct.genres.toString(),
    });

    Get.snackbar(
      'Product Pages',
      'Product Berhasil Di Bookmark',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.secondarygreen,
      colorText: AppColor.neutrallight,
      duration: Duration(seconds: 1),
    );
    fetchMarkProduct();
  }

  var productMark = <TvshowModel>[].obs;

  void fetchMarkProduct() async {
    final mapList = await db.getMarkProduct();

    final list = mapList.map((row) => TvshowModel.fromJson(row)).toList();

    productMark.assignAll(list);

    print("Data Marked: $productMark");
  }

  void deleteMarkProduct(int i) async {
    final product = productMark[i];

    await db.deleteProduct(product.id);

    Get.snackbar(
      'Product Pages',
      'Product Berhasil Di Hapus',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.secondarygreen,
      colorText: AppColor.neutrallight,
      duration: Duration(seconds: 1),
    );

    fetchMarkProduct();
  }
}

  void fetchMarkTvShow() {}
