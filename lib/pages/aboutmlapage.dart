import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:sarasari_saokat/constants/urls.dart';


class Aboutmlapage extends StatefulWidget {
  const Aboutmlapage({super.key});

  @override
  State<Aboutmlapage> createState() => _AboutmlapageState();
}

class _AboutmlapageState extends State<Aboutmlapage> {
  String appBarTitle = "Loading...";
  String htmlContent = "";
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    fetchPageContent();
  }

  Future<void> fetchPageContent() async {
    try {
      final response = await http.get(
        Uri.parse(Appurls.aboutmla),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          appBarTitle = data['title'];
          htmlContent = data['html_content'];
          isLoading = false;
        });
      } else {
        setState(() {
          appBarTitle = "Error";
          hasError = true;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        appBarTitle = "Failed to load";
        hasError = true;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : hasError
              ? const Center(child: Text("Failed to load content."))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Html(data: htmlContent),
                ),
    );
  }
}
