import 'package:flutter/material.dart';
import 'package:mla/constants/colors.dart';
import 'package:mla/pages/complaintpage.dart';
import 'package:mla/pages/connectpage.dart';
import 'package:mla/pages/feedpage.dart';
import 'package:mla/pages/homepage.dart';
import 'package:mla/pages/profilepage.dart';
import 'package:mla/pages/taskpage.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final _pages = [
    Homepage(),
    TaskPage(),
    ComplaintPage(),
    ConnectPage(),
    ProfilePage()
    // FeedPage()
    ];
  var _currentindex =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: _pages[_currentindex],
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),

        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.bannercolor,
          unselectedItemColor: Colors.white,
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: "Task"),
          BottomNavigationBarItem(icon: Icon(Icons.loupe_rounded), label: "Complain"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Connect"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "profile"),
          // BottomNavigationBarItem(icon: Icon(Icons.feed), label: "Feed"),
        ],
        currentIndex: _currentindex,
        onTap: (value) => setState(() {
          print(value);
          _currentindex =value;
        }),
        ),
      ),
    );
  }
}