import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mla/utils/profilecheck.dart';
import 'package:responsive_grid/responsive_grid.dart';
import 'package:standard_searchbar/new/standard_search_anchor.dart';
import 'package:standard_searchbar/new/standard_suggestion.dart';
import 'package:standard_searchbar/new/standard_suggestions.dart';
import 'package:mla/constants/colors.dart';

import 'package:standard_searchbar/new/standard_search_bar.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String getGreeting() {
      final hour = DateTime.now().hour;

      if (hour < 12) {
        return 'Good Morning';
      } else if (hour < 17) {
        return 'Good Afternoon';
      } else {
        return 'Good Evening';
      }
    }
  var name ="";
  
  Future<void> loadProfile() async {
  final profile = await getUserProfile();
  if (profile != null) {
    setState(() {
      name = profile['full_name'];
    });
  }
}

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadProfile();


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(getGreeting()),
            name !=""?Text("  "+name, textScaleFactor: 0.8,style: TextStyle(color: Colors.blueGrey),):Container()
          ],
        ),
        
        automaticallyImplyLeading: false,
      
      ),
      body: SingleChildScrollView(
          child:Column(
            children: [
              SizedBox(height: 8,),
                StandardSearchAnchor(
                  searchBar: StandardSearchBar(),
                   suggestions: StandardSuggestions(
                      suggestions: [
                        StandardSuggestion(text: 'Suggestion 1'),
                        StandardSuggestion(text: 'Suggestion 2'),
                        StandardSuggestion(text: 'Suggestion 3'),
                      ],
                    )),
      
                    SizedBox(height: 8,),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 8.0),
                      decoration: BoxDecoration(
                        
                        borderRadius: BorderRadius.circular(16),
                        color: AppColors.bannercolor
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                            child: Column(
                              
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Saokat Molla", 
                                textScaleFactor: 1.6,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold
                                ), ),
                                Text("MLA 139 Canning Purba",
                                style: TextStyle(
                                  color: Colors.white,
                                )
                                ),
                                SizedBox(height: 10,),
                                ElevatedButton(
                                  onPressed: (){
                                    Navigator.pushNamed(context, "/aboutmla");
                                  },
                                  child: Text("Know your MLA"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.amberAccent,
                                    foregroundColor: Colors.black
                                  )
                                  ),
                                  
                              ],
                            ),
                          ),
                          Positioned(
                            top: 6,
                            right: 0,
                            child: Image.asset(
                              "assets/images/saokat.png",
                               height: MediaQuery.of(context).size.height/5.2,))
                        ],
                      ),
                    ),
                    SizedBox(height: 8,),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 4.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0)
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(8),
                        child: ResponsiveGridRow(
                          
                          children: [
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pushNamed(context, "/mla_calendar");
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.calendar_today, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("MLA \nCalendar", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/chatpage"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.message, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("Chat with\nMLA Office", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/complaintpage"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.exclamationmark_circle, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("Record \nComplaint", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/issuetracker"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.doc_plaintext, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("Issue\nTracker", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 3,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/areagallary"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  
                                  height: 100,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.image, color: AppColors.iconcolor,size: 32,),
                                      SizedBox(height: 6,),
                                      Text("Your Area\nGallery", 
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        
                                        ), textScaleFactor: 1.0,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 3,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/peoplevoice"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 100,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.video, color: AppColors.iconcolor,size: 32,),
                                      SizedBox(height: 6,),
                                      Text("Voice of \nPeople", 
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        
                                        ), )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 3,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/feedpage"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                                  height: 100,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.rss, color: AppColors.iconcolor,size: 32,),
                                      SizedBox(height: 6,),
                                      Text("Constituency\nNews Feed", 
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        
                                        ), )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 3,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/announcementpage"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 100,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.bullhorn, color: AppColors.iconcolor,size: 32,),
                                      SizedBox(height: 6,),
                                      Text("Events & \nAnnounces", 
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        
                                        ), )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/devdashboard"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.chartColumn, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("Development\nDashboard", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/govtschemepage"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(FontAwesomeIcons.angellist, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("Goverment\nSchemes", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/commiteelist"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.exclamationmark_circle, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("Commitee \nList", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ResponsiveGridCol(
                              lg: 3,
                              xs: 6,
                              md: 4,
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(context, "/geomapservice"),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  height: 80,
                                  alignment: Alignment(0, 0),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGray,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.location_solid, color: AppColors.iconcolor,size: 35,),
                                      SizedBox(width: 14,),
                                      Text("GeoMap\nSupport", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.1,)
                                    ],
                                  ),
                                ),
                              ),
                            )
                          
                          
                        
                        ]),
                      ),
                    ),
      
                    SizedBox(height: 8,),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          Container(
                            width: (MediaQuery.of(context).size.width/2)-10,
                            child: Text(
                              "Events",
                              textScaleFactor: 1.5,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            width: (MediaQuery.of(context).size.width/2)-10  ,
                            alignment: Alignment(1, 1),
                            child: Text(
                              "See More   "
                              , textAlign: TextAlign.end,
                              textScaleFactor: 1.2,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 8,),
      
                    Container(
                      height: 100,
                      width:MediaQuery.of(context).size.width ,
                    ),
                    SizedBox(height: 8,)
      
      
                ],
            ),
          ),
    );
  }
}