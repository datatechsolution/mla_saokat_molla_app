class ComplaintModel {
  final int id;
  final String issuePlace;
  final String issueType;
  final String description;
  final String status;
  final String issueDate;

  ComplaintModel({
    required this.id,
    required this.issuePlace,
    required this.issueType,
    required this.description,
    required this.status,
    required this.issueDate,
  });

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      id: json['id'],
      issuePlace: json['issue_place'],
      issueType: json['issue_type'],
      description: json['description'],
      status: json['status'],
      issueDate: json['issue_date'],
    );
  }
}
