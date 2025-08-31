import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sarasari_saokat/utils/customfun.dart';

class ConnectPage extends StatefulWidget {
  const ConnectPage({super.key});

  @override
  State<ConnectPage> createState() => _ConnectPageState();
}

class _ConnectPageState extends State<ConnectPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Colors.blueAccent,
        centerTitle: true,
        foregroundColor: Colors.white,
        title: Text("Chat with MLA Office"),
      ),
      body: Container(
        color: const Color.fromARGB(255, 218, 220, 236),
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
            child: Container(
              
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                      SizedBox(
                        height: 20,
                      ),
                      Center(
                        child: ClipOval(
                            child: Image.asset(
                            "assets/images/saokat.png",
                            width: 200,
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(height: 40,),
                      Center(
                        child: 
                        Container(
                          width: MediaQuery.of(context).size.width - 40,
                          
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14)
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 0, 45, 82),
                                  borderRadius: BorderRadius.only(topRight: Radius.circular(14), topLeft: Radius.circular(14),)
                                ),
                                
                                child: Text("আপনার সহায়তায় শওকত মোল্লা সর্বত্র ",textScaleFactor: 1.2, style: TextStyle(color: Colors.white), textAlign: TextAlign.center,),
                              ),
                              SizedBox(height: 20,),
                              InkWell(
                                onTap: () {
                                   openWhatsApp(message: "Hello");
                                },
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 179, 135, 3),
                                    borderRadius: BorderRadius.circular(14)
                                  ),
                                  margin: EdgeInsets.symmetric(horizontal: 40),
                                  padding: EdgeInsets.all(8),
                                  child: Text("Start Chat ",textScaleFactor: 1.2, style: TextStyle(color: Colors.white), textAlign: TextAlign.center,),
                                ),
                                
                              ),
                              SizedBox(height: 28,),
                              Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.shade300,
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        )
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        /// Top row with avatar and title
                                        Row(
                                          children: [
                                            Icon(FontAwesomeIcons.wind),
                                            const SizedBox(width: 8),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: const [
                                                Text(
                                                  "আপনার প্রতিনিধি", // Top title
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                Text(
                                                  "আপনি এমএলএ অফিসের সঙ্গে যোগাযোগ করেছেন",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
        
                                        /// Message content
                                        const Text(
                                          "আপনি এমএলএ এবং তার টিমের সঙ্গে যোগাযোগ করেছেন। তারা কি আপনার সমস্যার সমাধান করেছে? ❤️",
                                          style: TextStyle(
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ))
        
                            ],
                          ),
                        ),
        
                      )
        
                ],
              ),
            ),
        ),
      ),
    );
  }
}