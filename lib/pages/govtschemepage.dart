import 'package:flutter/material.dart';
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:sarasari_saokat/models/govtscheme.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:sarasari_saokat/pages/schemedetailspage.dart';

class Govtschemepage extends StatefulWidget {
  const Govtschemepage({super.key});

  @override
  State<Govtschemepage> createState() => _GovtschemepageState();
}

class _GovtschemepageState extends State<Govtschemepage> {
  List<GovtScheme> schemes = [];
  bool isLoading = true;

  Future<void> fetchSchemes() async {
    print("hello");
    final response = await http.get(Uri.parse(Appurls.govtscheme));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      setState(() {
        schemes = data.map((e) => GovtScheme.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }

  Widget buildItem(GovtScheme scheme) {
    print(scheme.logoUrl);
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => GovtSchemeDetailsPage(id: scheme.id)),
        );
      },
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                Appurls.host+scheme.logoUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(Icons.error),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(scheme.name, textAlign: TextAlign.center),
        ],
      ),
    );
  }

   @override
  void initState() {
    super.initState();
    fetchSchemes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Government Schemes")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Explore Government Schemes", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Expanded(
                    child: GridView.builder(
                      itemCount: schemes.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.9,
                      ),
                      itemBuilder: (_, i) => buildItem(schemes[i]),
                    ),
                  ),
                ],
              ),
            ),
    );

  }
}