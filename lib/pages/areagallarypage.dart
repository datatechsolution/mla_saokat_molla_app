import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'dart:convert';

import 'package:sarasari_saokat/models/areagallerymodel.dart';

class Areagallarypage extends StatefulWidget {
  const Areagallarypage({super.key});

  @override
  State<Areagallarypage> createState() => _AreagallarypageState();
}

class _AreagallarypageState extends State<Areagallarypage> {
  List<AreaGalleryModel> gallery = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchGallery();
  }

  Future<void> fetchGallery() async {
    final response = await http.get(Uri.parse(Appurls.galleryurl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      setState(() {
        gallery = data.map((e) => AreaGalleryModel.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load gallery (${response.statusCode})")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Area Gallery")),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: gallery.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final item = gallery[index];
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        item.image,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) =>
                            loadingProgress == null
                                ? child
                                : const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                    Container(
                      color: Colors.black45,
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        item.caption,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                );
              },
            ),
    );

  }
}