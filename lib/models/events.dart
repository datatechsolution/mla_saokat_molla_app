class Event {
  final int id;
  final String title;
  final String description;
  final String eventDate;
  final String place;
  final String expectedAudience;
  final String? image;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
    required this.place,
    required this.expectedAudience,
    this.image,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      eventDate: json['event_date'],
      place: json['place'],
      expectedAudience: json['expected_audience'],
      image: json['image'],
    );
  }
}
