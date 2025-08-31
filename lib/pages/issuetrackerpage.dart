import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:sarasari_saokat/models/complaints.dart';
import 'package:sarasari_saokat/pages/complaintdetailedpage.dart';
import 'package:sarasari_saokat/utils/logincheck.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class IssueTrackerPage extends StatefulWidget {
  const IssueTrackerPage({super.key});

  @override
  State<IssueTrackerPage> createState() => _IssueTrackerPageState();
}

class _IssueTrackerPageState extends State<IssueTrackerPage> {

  
  Future<void> _checkLogin() async {
    bool isLoggedIn = await checkTokens();

    if (!mounted) return;

    if (isLoggedIn) {
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
  List<ComplaintModel> complaints = [];

  bool isLoading = true;
  Future<void> fetchComplaints() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token == null) return;

    final response = await http.get(
      Uri.parse(Appurls.complaintsurl),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      setState(() {
        complaints = data.map((e) => ComplaintModel.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading complaints: ${response.statusCode}")),
      );
    }
  }

   @override
  void initState() {
    super.initState();
    _checkLogin();
    fetchComplaints();
  }
  Color getStatusColor(String status) {
    switch (status) {
      case 'submitted':
        return Colors.orange;
      case 'under process':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Track your Issues"),
        centerTitle: true,
      ),
      body: isLoading
          ?  Center(child: Lottie.asset(
                    'assets/animation/load.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  ))
          : complaints.length >0? ListView.builder(
              itemCount: complaints.length,
              itemBuilder: (context, index) {
                final complaint = complaints[index];
                return Card(
                  color: getStatusColor(complaint.status).withOpacity(0.1),
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(
                      complaint.issueType,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("${complaint.issuePlace}\n${complaint.status}"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ComplaintDetailPage(complaint: complaint),
                        ),
                      );
                    },
                  ),
                );
              },
            ):Container(
              child: Center(
                child: Text("No Issues or Complaints yet"),
              ),
            )
    );
}}