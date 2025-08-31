import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:sarasari_saokat/models/announcementmodel.dart';
import 'package:sarasari_saokat/pages/announcementpreviewpage.dart';

class Announcementpage extends StatefulWidget {
  const Announcementpage({super.key});

  @override
  State<Announcementpage> createState() => _AnnouncementpageState();
}

class _AnnouncementpageState extends State<Announcementpage> {
  List<EventAnnouncementModel> items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    final response = await http.get(Uri.parse(Appurls.eventannouncement));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      setState(() {
        items = data.map((e) => EventAnnouncementModel.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }

  Widget buildItem(EventAnnouncementModel item) {
    final displayImage = item.mediaType == 'image'
        ? item.mediaUrl
        : item.thumbnail ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EventPreviewPage(item: item)),
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              Appurls.host+displayImage!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
            ),
          ),
          if (item.mediaType != 'image')
            const Icon(Icons.play_circle_fill, size: 40, color: Colors.white),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              color: Colors.black54,
              child: Text(
                item.title,
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Events & Announcements")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : items.length ==0 ? Center(
            child: Text("No content yet"),
          ):Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemBuilder: (_, i) => buildItem(items[i]),
              ),
            ),
    );

  }
}