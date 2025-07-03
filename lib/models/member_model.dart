class CommitteeMember {
  final String? name;
  final String? post;
  final String? phone;
  final String? imageUrl;

  CommitteeMember({
    this.name,
    this.post,
    this.phone,
    this.imageUrl,
  });

  factory CommitteeMember.fromJson(Map<String, dynamic> json) {
    return CommitteeMember(
      name: json['name'],
      post: json['post'],
      phone: json['phone'],
      imageUrl: json['image'],
    );
  }
}
