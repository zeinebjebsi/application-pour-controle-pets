import 'package:flutter/material.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(const FoodDispenserApp());
}

class FoodDispenserApp extends StatelessWidget {
  const FoodDispenserApp({super.key});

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
