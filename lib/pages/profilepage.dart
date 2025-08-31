import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sarasari_saokat/utils/logincheck.dart';
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String fullName = '';
  String email = '';
  String username = '';
  String role = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkLogin();
    _loadProfile();
  }

  Future<void> _checkLogin() async {
    bool isLoggedIn = await checkTokens();
    if (!mounted) return;
    if (!isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken == null) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/login');
      return;
    }

    try {
      final response = await http.get(
        Uri.parse(Appurls.profileurl),
        headers: {'Authorization': 'Bearer $accessToken'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          fullName = data['full_name'] ?? '';
          email = data['email'] ?? '';
          username = data['username'] ?? '';
          role = data['role'] ?? '';
          isLoading = false;
        });
      } else {
        print('Failed to load profile: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Error loading profile: $e');
      setState(() => isLoading = false);
    }
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  Widget _buildTile({required IconData icon, required String title, VoidCallback? onTap}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        leading: Icon(icon, color: Colors.deepPurple, size: 20),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return  Scaffold(
        body: Center(child: Lottie.asset(
                    'assets/animation/load.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  )),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/images/profile.png'), // Make sure to add this in pubspec.yaml
          ),
          const SizedBox(height: 10),
          Text(
            fullName.isNotEmpty ? fullName : username,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 5),
          Text(email, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                _buildTile(
                  icon: Icons.task_alt,
                  title: 'My Tasks',
                  onTap: () => Navigator.pushNamed(context, '/taskpage'),
                ),
                _buildTile(
                  icon: Icons.report_problem,
                  title: 'My Issues',
                  onTap: () => Navigator.pushNamed(context, '/issuetracker'),
                ),
                _buildTile(
                  icon: Icons.help_outline,
                  title: 'FAQs',
                  onTap: () => Navigator.pushNamed(context, '/faq'),
                ),
                _buildTile(
                  icon: Icons.logout,
                  title: 'Logout',
                  onTap: _logout,
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              'Logged in as: ${role.isNotEmpty ? role : 'Unknown'}',
              style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
