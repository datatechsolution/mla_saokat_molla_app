class VoiceOfPeopleModel {
  final int id;
  final String mediaType;
  final String mediaUrl;
  final String? thumbnailUrl;
  final String caption;

  VoiceOfPeopleModel({
    required this.id,
    required this.mediaType,
    required this.mediaUrl,
    required this.caption,
    this.thumbnailUrl,
  });

  factory VoiceOfPeopleModel.fromJson(Map<String, dynamic> json) {
    return VoiceOfPeopleModel(
      id: json['id'],
      mediaType: json['media_type'],
      mediaUrl: json['media_file'],
      thumbnailUrl: json['thumbnail'],
      caption: json['caption'],
    );
  }
}
