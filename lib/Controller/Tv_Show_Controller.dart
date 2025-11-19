import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_07/Database/Db_helper.dart';
import 'package:pas_mobile_11pplg2_07/Models/Tv_Show_model.dart';
import 'package:pas_mobile_11pplg2_07/Network/Network_API.dart';
import 'package:pas_mobile_11pplg2_07/theme/App_Color.dart';

class TvShowController extends GetxController {
  var isloading = false.obs;
  var tvShowList = <TvshowModel>[].obs;
  var productMark = <TvshowModel>[].obs;

  final db = DBHelper();

  @override
  void onInit() {
    super.onInit();
    fetchTvShow();
    fetchMarkProduct();
  }

  Future<void> fetchTvShow() async {
    final url = Uri.parse(NetworkApi.BASE_URL_PRODUCT);

    try {
      isloading.value = true;

      final res = await http.get(url);

      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);

        tvShowList.assignAll(
          data.map((e) => TvshowModel.fromJson(e)).toList(),
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: AppColor.secondaryred,
          colorText: AppColor.neutrallight);
    } finally {
      isloading.value = false;
    }
  }

  void markFavoriteProduct(int i) async {
    final p = tvShowList[i];

    await db.markProduct({
      "id": p.id,
      "name": p.name,
      "genres": p.genres.join(","),
      "image_medium": p.image.medium,
      "image_original": p.image.original,
    });

    Get.snackbar("Bookmark", "Ditambahkan",
        backgroundColor: AppColor.secondarygreen,
        colorText: AppColor.neutrallight);

    fetchMarkProduct();
  }

  void fetchMarkProduct() async {
    final mapList = await db.getMarkProduct();

    final list = mapList.map((row) {
      return TvshowModel.fromJson({
        "id": row["id"],
        "name": row["name"],
        "genres": row["genres"].toString().split(","),

        "image": {
          "medium": row["image_medium"],
          "original": row["image_original"],
        }
      });
    }).toList();

    productMark.assignAll(list);
  }

  void deleteMarkProduct(int i) async {
    final item = productMark[i];

    await db.deleteProduct(item.id ?? 0);


    fetchMarkProduct();
  }
}
