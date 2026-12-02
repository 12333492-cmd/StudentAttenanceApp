
import 'package:flutter/material.dart';
import 'attendance.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Attendance'),
        centerTitle: true,
      ),

      body: const AttendanceWidget(),
    );
  }
}
