import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'dart:convert';

import 'package:sarasari_saokat/models/voiceofpeoplemodel.dart';
import 'package:sarasari_saokat/pages/voicepreviewpage.dart';

class VoiceOfpeoplePage extends StatefulWidget {
  const VoiceOfpeoplePage({super.key});

  @override
  State<VoiceOfpeoplePage> createState() => _VoiceOfpeoplePageState();
}

class _VoiceOfpeoplePageState extends State<VoiceOfpeoplePage> {
  List<VoiceOfPeopleModel> items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchVoiceItems();
  }

  Future<void> fetchVoiceItems() async {
    final response = await http.get(Uri.parse(Appurls.peoplevoiceurls));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      setState(() {
        items = data.map((e) => VoiceOfPeopleModel.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load (${response.statusCode})")),
      );
    }
  }

  Widget buildItem(VoiceOfPeopleModel item) {
  final imageToShow = item.mediaType == 'video'
      ? item.thumbnailUrl ?? ''  // fallback if missing
      : item.mediaUrl;

  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => VoicePreviewPage(item: item)),
      );
    },
    child: Stack(
      alignment: Alignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageToShow,
            width: double.infinity,
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Center(child: Text("Error loading image")),
          ),
        ),
        if (item.mediaType == 'video')
          const Icon(Icons.play_circle_fill, size: 50, color: Colors.white),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            color: Colors.black54,
            padding: const EdgeInsets.all(8),
            child: Text(
              item.caption,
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
    appBar: AppBar(title: const Text("Voice of People")),
    body: isLoading
        ? const Center(child: CircularProgressIndicator())
        : items.isEmpty
            ? const Center(child: Text("No content yet"))
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 columns
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (_, index) => buildItem(items[index]),
                ),
              ),
  );


  }
}