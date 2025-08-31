import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mla/Api/firebaseapi.dart';
import 'package:mla/constants/colors.dart';
import 'package:mla/pages/aboutmlapage.dart';
import 'package:mla/pages/announcementpage.dart';
import 'package:mla/pages/areagallarypage.dart';
import 'package:mla/pages/commiteedetailspage.dart';
import 'package:mla/pages/complaintpage.dart';
import 'package:mla/pages/connectpage.dart';
import 'package:mla/pages/dashboard.dart';
import 'package:mla/pages/devdashboardpage.dart';
import 'package:mla/pages/faqpage.dart';
import 'package:mla/pages/feedpage.dart';
import 'package:mla/pages/geomapservicepage.dart';
import 'package:mla/pages/govtschemepage.dart';
import 'package:mla/pages/issuetrackerpage.dart';
import 'package:mla/pages/loginpage.dart';
import 'package:mla/pages/mla_calendarpage.dart';
import 'package:mla/pages/peoplevoicepage.dart';
import 'package:mla/pages/register.dart';
import 'package:mla/pages/splashpage.dart';
import 'package:mla/pages/taskpage.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  // await FirebaseApi().initNotifications();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MLA Saokat Molla',
      theme: ThemeData(
        appBarTheme: AppBarTheme( backgroundColor: AppColors.appbarcolor),
        
      ),
      initialRoute: "/reg",
      routes: {
        '/': (context) => Dashboard(),
        '/mla_calendar': (context) => MlaCalendarpage(),
        '/chatpage': (context) => ConnectPage(),
        '/complaintpage': (context) => ComplaintPage(),
        '/issuetracker': (context) => IssueTrackerPage(),
        '/areagallary': (context) => Areagallarypage(),
        '/login': (context) => LoginPage(),
        '/reg': (context) => RegisterPage(),
        '/faq': (context) => FAQpage(),
        '/peoplevoice': (context) => VoiceOfpeoplePage(),
        '/feedpage': (context) => FeedPage(),
        '/announcementpage': (context) => Announcementpage(),
        '/splash': (context) => SplashPage(),
        '/devdashboard': (context) => DevDashboardPage(),
        '/govtschemepage': (context) => Govtschemepage(),
        '/geomapservice': (context) => GeoMapServicepage(),
        '/taskpage': (context) => TaskPage(),
        '/aboutmla': (context) => Aboutmlapage(),
        '/commiteelist': (context) => Commiteedetailspage(),
      },
    );
  }
}
