import 'package:flutter/material.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Manage Your Tasks"), centerTitle: true, backgroundColor: Colors.blueAccent,),
      body: Center(
        child: Text("No Task yet."),
      ),
    );
  }
}