import 'package:flutter/material.dart';
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:sarasari_saokat/models/govtscheme.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GovtSchemeDetailsPage extends StatefulWidget {
  final int id;
  const GovtSchemeDetailsPage({super.key, required this.id});

  @override
  State<GovtSchemeDetailsPage> createState() => _GovtSchemeDetailsPageState();
}

class _GovtSchemeDetailsPageState extends State<GovtSchemeDetailsPage> {
  Map<String, dynamic>? scheme;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDetails();
  }

  Future<void> fetchDetails() async {
    final response = await http.get(Uri.parse("${Appurls.govtschemedetails}${widget.id}/"));
    if (response.statusCode == 200) {
      setState(() {
        scheme = json.decode(response.body);
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scheme Details")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : scheme == null
              ? const Center(child: Text("Details not available"))
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: ListView(
                    children: [
                      Image.network(Appurls.host +scheme!['scheme']['logo']),
                      const SizedBox(height: 12),
                      Text(scheme!['scheme']['name'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Divider(),
                      const SizedBox(height: 10),
                      Text(scheme!['description'] ?? ""),
                      if ((scheme!['eligibility'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 10),
                        const Text("Eligibility", style: TextStyle(fontWeight: FontWeight.bold)),
                        Divider(),
                        Text(scheme!['eligibility']),
                      ],
                      if ((scheme!['benefits'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 10),
                        const Text("Benefits", style: TextStyle(fontWeight: FontWeight.bold)),
                        Divider(),
                        Text(scheme!['benefits']),
                      ],
                      if ((scheme!['how_to_apply'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 10),
                        const Text("How to Apply", style: TextStyle(fontWeight: FontWeight.bold)),
                        Divider(),
                        Text(scheme!['how_to_apply']),
                      ],
                    ],
                  ),
                ),
    );
  }
}
