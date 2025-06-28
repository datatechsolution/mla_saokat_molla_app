import 'package:flutter/material.dart';
import 'package:mla/constants/colors.dart';
import 'package:mla/pages/dashboard.dart';
import 'package:mla/pages/loginpage.dart';
import 'package:mla/pages/mla_calendarpage.dart';
import 'package:mla/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: AppBarTheme( backgroundColor: AppColors.appbarcolor),
        
      ),
      initialRoute: "/login",
      routes: {
        '/': (context) => Dashboard(),
        '/mla_calendar': (context) => MlaCalendarpage(),
        '/login': (context) => LoginPage(),
      },
    );
  }
}
