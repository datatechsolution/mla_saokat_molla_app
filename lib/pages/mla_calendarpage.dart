import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sarasari_saokat/models/events.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:sarasari_saokat/pages/eventdetailedpage.dart';

class MlaCalendarpage extends StatefulWidget {
  const MlaCalendarpage({super.key});

  @override
  State<MlaCalendarpage> createState() => _MlaCalendarpageState();
}

class _MlaCalendarpageState extends State<MlaCalendarpage> {
  List<Event> events = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchEvents();
  }
  Future<void> fetchEvents() async {
    final response = await http.get(Uri.parse('https://saokatmolla.pythonanywhere.com/api/events/'));
    if (response.statusCode == 200) {
      final List decoded = json.decode(response.body);
      setState(() {
        events = decoded.map((e) => Event.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MLA Events Calendar')),
      body: isLoading
          ?  Center(child: Lottie.asset(
                    'assets/animation/load.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  ))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => EventDetailPage(event: event)),
                  ),
                  child: Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(event.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("Date: ${event.eventDate}\nPlace: ${event.place}"),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                );
              },
            ),
    );

  }
}