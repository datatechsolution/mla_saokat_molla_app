import 'package:flutter/material.dart';
import 'package:sarasari_saokat/utils/logincheck.dart';

class GeoMapServicepage extends StatefulWidget {
  const GeoMapServicepage({super.key});

  @override
  State<GeoMapServicepage> createState() => _GeoMapServicepageState();
}

class _GeoMapServicepageState extends State<GeoMapServicepage> {
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }
  
  Future<void> _checkLogin() async {
    bool isLoggedIn = await checkTokens();

    if (!mounted) return;

    if (isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
    );
  }
}