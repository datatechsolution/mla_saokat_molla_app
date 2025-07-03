class EventAnnouncementModel {
  final int id;
  final String title;
  final String caption;
  final String mediaType;
  final String? mediaUrl;
  final String? youtubeUrl;
  final String? thumbnail;

  EventAnnouncementModel({
    required this.id,
    required this.title,
    required this.caption,
    required this.mediaType,
    this.mediaUrl,
    this.youtubeUrl,
    this.thumbnail,
  });

  factory EventAnnouncementModel.fromJson(Map<String, dynamic> json) {
    return EventAnnouncementModel(
      id: json['id'],
      title: json['title'],
      caption: json['caption'],
      mediaType: json['media_type'],
      mediaUrl: json['image_or_video'],
      youtubeUrl: json['youtube_url'] == null?"":json['youtube_url'],
      thumbnail: json['thumbnail'],
    );
  }
}
