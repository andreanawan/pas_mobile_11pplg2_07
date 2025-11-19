import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_07/Controller/Tv_Show_Controller.dart';
import 'package:pas_mobile_11pplg2_07/widget/Tv_Show_widget.dart';

class TvShowPages extends StatelessWidget {
  final controller = Get.put(TvShowController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isloading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () async => controller.fetchTvShow(),
          child: ListView.builder(
            itemCount: controller.tvShowList.length,
            itemBuilder: (context, index) {
              final tv = controller.tvShowList[index];

              return TvShowWidget(
                image: tv.image.medium,
                Name: tv.name,
                genres: tv.genres.join(", "),
                text: "Bookmark",
                onFavoriteTap: () {
                  controller.markFavoriteProduct(index);
                },
              );
            },
          ),
        );
      }),
    );
  }
}
