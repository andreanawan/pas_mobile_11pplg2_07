class TvshowModel {
  int? id;
  String name;
  List<String> genres;
  TvImage image;

  TvshowModel({
    this.id,
    required this.name,
    required this.genres,
    required this.image,
  });

  factory TvshowModel.fromJson(Map<String, dynamic> json) {
    return TvshowModel(
      id: json["id"],
      name: json["name"] ?? "Unknown Title",
      genres: json["genres"] != null
          ? List<String>.from(json["genres"].map((e) => e.toString()))
          : [],
      image: json["image"] != null
          ? TvImage.fromJson(json["image"])
          : TvImage(
              medium: "https://via.placeholder.com/150",
              original: "https://via.placeholder.com/300",
            ),
    );
  }
}

class TvImage {
  final String medium;
  final String original;

  TvImage({
    required this.medium,
    required this.original,
  });

  factory TvImage.fromJson(Map<String, dynamic> json) {
    return TvImage(
      medium: json["medium"] ?? "https://via.placeholder.com/150",
      original: json["original"] ?? "https://via.placeholder.com/300",
    );
  }
}
