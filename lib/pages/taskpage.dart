import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:sarasari_saokat/pages/addtaskpage.dart';
import 'package:sarasari_saokat/utils/logincheck.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {

  bool _beneficiaryaddaccess=false;
  @override
  void initState() {
    super.initState();
    _checkLogin();
    checkUserCanAddBeneficiary();
  }
  Future<bool> checkUserCanAddBeneficiary() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('access_token');

  if (token == null) return false;

  try {
    final response = await http.get(
      Uri.parse(Appurls.check_add_benficiary),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      bool access = data['can_add_beneficiary'] == true;
      if(access){
        setState(() {
          _beneficiaryaddaccess=true;
        });
      }
      return access;
    } else {
      print("Check failed with ${response.statusCode}");
      print(response.body);
      return false;
    }
  } catch (e) {
    print("Error checking access: $e");
    return false;
  }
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
      appBar: AppBar(title: Text("Manage Your Tasks"), centerTitle: true, backgroundColor: Colors.blueAccent,),
      body: _beneficiaryaddaccess == false ?Center(
        child: Text("No Task yet."),
      ):ListView(
        children: [
          SizedBox(height: 8,),
          Container(
            padding: EdgeInsets.all(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: ListTile(
                
                tileColor: Colors.blueAccent,
                title: Text("Add Beneficiary"),
                leading: Icon(Icons.person_add),
                subtitle: Text(""),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return AddTaskPage();
                  },));
                },
              ),
            ),
          )
        ],

      ),
    );
  }
}