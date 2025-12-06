import 'package:flutter/material.dart';
import 'screens/dashboard.dart';
import 'screens/control.dart';
import 'screens/schedule.dart';
import 'screens/stats.dart';
import 'screens/settings.dart';

void main() {
  runApp(FoodDispenserApp());
}

class FoodDispenserApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Pet Feeder',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: DashboardScreen(),
    );
  }
}
