import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> checkTokens() async {
  final prefs = await SharedPreferences.getInstance();
  final accessToken = prefs.getString('access_token');
  final refreshToken = prefs.getString('refresh_token');

  if (accessToken == null || refreshToken == null) {
    return false;
  }

  // Step 1: Try to validate access token
  final profileResponse = await http.get(
    Uri.parse(Appurls.profileurl), // your protected endpoint
    headers: {
      'Authorization': 'Bearer $accessToken',
    },
  );

  if (profileResponse.statusCode == 200) {
    // Access token is valid
    return true;
  } else if (profileResponse.statusCode == 401) {
    // Access token invalid or expired, try refresh
    final refreshResponse = await http.post(
      Uri.parse(Appurls.refreshtokenurl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'refresh': refreshToken}),
    );

    if (refreshResponse.statusCode == 200) {
      final newTokenData = jsonDecode(refreshResponse.body);
      final newAccessToken = newTokenData['access'];

      if (newAccessToken != null) {
        await prefs.setString('access_token', newAccessToken);
        return true;
      }
    }
  }

  // Token invalid and refresh failed
  return false;
}
