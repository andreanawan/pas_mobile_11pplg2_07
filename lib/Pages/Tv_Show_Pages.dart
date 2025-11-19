import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Tv_Show_Controller.dart';
import 'package:pas_mobile_11pplg2_07/widget/Tv_Show_widget.dart';


class TvShowPages extends StatelessWidget {
  TvShowPages({super.key});
  final controller = Get.find<TvShowController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(left: 10, right: 10),
        child: Obx(() {
          if (controller.isloading.value) {
            return Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            child: ListView.builder(
              itemBuilder: (context, index) {
                final Tv = controller.tvShowList[index];
                return TvShowWidget(
                  image: Tv.image,
                  Name: Tv.name,
                  genres: Tv.genres.toString(),
                  text: "Bookmark",
                  onFavoriteTap: () {
                    controller.markFavoriteProduct(index);
                  },
                );
              },
              itemCount: controller.tvShowList.length,
            ),
            onRefresh: () async {
              controller.fetchTvShow();
            },
          );
        }),
      ),
    );
  }
}
