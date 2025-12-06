import 'package:flutter/material.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Statistiques")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Consommation aujourd'hui : 55 g",
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text("Consommation cette semaine : 330 g",
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 40),
            Container(
              height: 200,
              color: Colors.orange[50],
              child: Center(
                child: Text("Graphique consommation",
                    style: TextStyle(color: Colors.orange)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

