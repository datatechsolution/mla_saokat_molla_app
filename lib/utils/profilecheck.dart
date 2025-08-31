import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Map<String, dynamic>?> getUserProfile() async {
  final prefs = await SharedPreferences.getInstance();
  final accessToken = prefs.getString('access_token');

  if (accessToken == null) return null;

  try {
    final response = await http.get(
      Uri.parse(Appurls.profileurl), // replace with your domain/IP
      headers: {
        'Authorization': 'Bearer $accessToken',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data; // returns profile as Map
    } else {
      print('Profile fetch failed: ${response.statusCode}');
    }
  } catch (e) {
    print('Error fetching profile: $e');
  }

  return null;
}
