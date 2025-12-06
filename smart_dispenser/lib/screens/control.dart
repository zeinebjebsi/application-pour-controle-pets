import 'package:flutter/material.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  int grams = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contrôle manuel")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Quantité à distribuer (g)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Slider(
              min: 10,
              max: 200,
              divisions: 19,
              value: grams.toDouble(),
              label: "$grams g",
              onChanged: (value) {
                setState(() => grams = value.toInt());
              },
            ),
            ElevatedButton(
              onPressed: () {
                // TODO: appeler API ESP32 : /dispense?grams=XX
              },
              child: Text("Distribuer $grams g"),
            ),
            SizedBox(height: 25),

            Text("Contrôle de la trappe",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: /open
                  },
                  child: Text("Ouvrir"),
                ),
                ElevatedButton(
                  onPressed: () {
                    // TODO: /close
                  },
                  child: Text("Fermer"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

