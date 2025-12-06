import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  List<Map<String, dynamic>> schedule = [
    {"time": "08:00", "grams": 40},
    {"time": "19:00", "grams": 60},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Planification")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: schedule.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.access_time),
                    title: Text("${schedule[index]['time']}"),
                    trailing: Text("${schedule[index]['grams']} g"),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: ajout d'un nouvel horaire
            },
            child: Text("+ Ajouter un horaire"),
          ),
        ],
      ),
    );
  }
}

