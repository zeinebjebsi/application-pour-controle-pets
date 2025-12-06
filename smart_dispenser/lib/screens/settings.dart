import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Paramètres")),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.wifi),
            title: Text("Connexion WiFi"),
          ),
          ListTile(
            leading: Icon(Icons.balance),
            title: Text("Calibration du poids"),
          ),
          ListTile(
            leading: Icon(Icons.pets),
            title: Text("Nom de l'animal"),
          ),
          ListTile(
            leading: Icon(Icons.nightlight_round),
            title: Text("Mode nuit"),
          ),
        ],
      ),
    );
  }
}

