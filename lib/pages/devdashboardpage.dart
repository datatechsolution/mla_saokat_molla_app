import 'package:flutter/material.dart';
import 'package:sarasari_saokat/utils/logincheck.dart';

class DevDashboardPage extends StatefulWidget {
  const DevDashboardPage({super.key});

  @override
  State<DevDashboardPage> createState() => _DevDashboardPageState();
}

class _DevDashboardPageState extends State<DevDashboardPage> {
  
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }
  
  Future<void> _checkLogin() async {
    bool isLoggedIn = await checkTokens();

    if (!mounted) return;

    if (isLoggedIn) {
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
      ),
      body: Center(
        child: Text("Coming Soon"),
      ),
    );
  }
}