import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:sarasari_saokat/Api/firebaseapi.dart';
import 'package:sarasari_saokat/constants/colors.dart';
import 'package:sarasari_saokat/pages/aboutmlapage.dart';
import 'package:sarasari_saokat/pages/announcementpage.dart';
import 'package:sarasari_saokat/pages/areagallarypage.dart';
import 'package:sarasari_saokat/pages/commiteedetailspage.dart';
import 'package:sarasari_saokat/pages/complaintpage.dart';
import 'package:sarasari_saokat/pages/connectpage.dart';
import 'package:sarasari_saokat/pages/dashboard.dart';
import 'package:sarasari_saokat/pages/devdashboardpage.dart';
import 'package:sarasari_saokat/pages/faqpage.dart';
import 'package:sarasari_saokat/pages/feedpage.dart';
import 'package:sarasari_saokat/pages/geomapservicepage.dart';
import 'package:sarasari_saokat/pages/govtschemepage.dart';
import 'package:sarasari_saokat/pages/issuetrackerpage.dart';
import 'package:sarasari_saokat/pages/loginpage.dart';
import 'package:sarasari_saokat/pages/mla_calendarpage.dart';
import 'package:sarasari_saokat/pages/peoplevoicepage.dart';
import 'package:sarasari_saokat/pages/register.dart';
import 'package:sarasari_saokat/pages/splashpage.dart';
import 'package:sarasari_saokat/pages/taskpage.dart';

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
