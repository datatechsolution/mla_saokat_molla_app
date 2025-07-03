class AreaGalleryModel {
  final int id;
  final String image;
  final String caption;

  AreaGalleryModel({required this.id, required this.image, required this.caption});

  factory AreaGalleryModel.fromJson(Map<String, dynamic> json) {
    return AreaGalleryModel(
      id: json['id'],
      image: json['image'],
      caption: json['caption'] ?? '',
    );
  }
}
