
import 'package:flutter/material.dart';

List<String> students = [
  'Mahmoud',
  'Youssef',
  'Ali',
  'Omar',
  'Hassan',
  'Karim',
  'Ziad',
  'Rami',
  'Fadi',
  'Charbel',
];

class AttendanceWidget extends StatefulWidget {
  const AttendanceWidget({super.key});

  @override
  State<AttendanceWidget> createState() => AttendanceWidgetState();
}

class AttendanceWidgetState extends State<AttendanceWidget> {

  List<String> status = List.filled(10, 'Present');

  void saveAttendance() {
    int present = status.where((s) => s == 'Present').length;
    int absent = status.where((s) => s == 'Absent').length;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved! Present: $present | Absent: $absent'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Text(
                    students[index],
                    style: const TextStyle(fontSize: 18),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Radio<String>(
                        value: 'Present',
                        groupValue: status[index],
                        onChanged: (value) {
                          setState(() {
                            status[index] = value!;
                          });
                        },
                      ),
                      const Text('Present'),

                      Radio<String>(
                        value: 'Absent',
                        groupValue: status[index],
                        onChanged: (value) {
                          setState(() {
                            status[index] = value!;
                          });
                        },
                      ),
                      const Text('Absent'),
                    ],
                  ),

                  const Divider(),
                ],
              );
            },
          ),
        ),

        ElevatedButton(
          onPressed: saveAttendance,
          child: const Text('Save Attendance'),
        ),
      ],
    );
  }
}
