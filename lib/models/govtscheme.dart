class GovtScheme {
  final int id;
  final String name;
  final String logoUrl;

  GovtScheme({required this.id, required this.name, required this.logoUrl});

  factory GovtScheme.fromJson(Map<String, dynamic> json) {
    return GovtScheme(
      id: json['id'],
      name: json['name'],
      logoUrl: json['logo'],
    );
  }
}
