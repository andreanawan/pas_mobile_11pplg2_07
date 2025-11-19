import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Tv_Show_Controller.dart';
import 'package:pas_mobile_11pplg2_07/widget/Tv_Show_widget.dart';

class BookmarkPages extends StatelessWidget {
  final controller = Get.put(TvShowController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.productMark.isEmpty) {
          return const Center(child: Text("Belum ada bookmark"));
        }

        return ListView.builder(
          itemCount: controller.productMark.length,
          itemBuilder: (context, index) {
            final tv = controller.productMark[index];

            return TvShowWidget(
              image: tv.image.medium,
              Name: tv.name,
              genres: tv.genres.join(", "),
              text: "Hapus",
              onFavoriteTap: () {
                controller.deleteMarkProduct(index);
              },
            );
          },
        );
      }),
    );
  }
}
