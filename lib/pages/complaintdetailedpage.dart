import 'package:flutter/material.dart';
import 'package:sarasari_saokat/models/complaints.dart';

class ComplaintDetailPage extends StatelessWidget {
  final ComplaintModel complaint;

  const ComplaintDetailPage({super.key, required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Complaint Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Issue Type: ${complaint.issueType}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text("Place: ${complaint.issuePlace}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Date: ${complaint.issueDate}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Status: ${complaint.status}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            const Text("Description:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(complaint.description),
          ],
        ),
      ),
    );
  }
}
