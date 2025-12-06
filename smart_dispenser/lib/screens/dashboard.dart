import 'package:flutter/material.dart';
import 'control.dart';
import 'schedule.dart';
import 'stats.dart';
import 'settings.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Smart Pet Feeder'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _infoCard(Icons.scale, "Poids restant", "350 g"),
            _infoCard(Icons.water_drop, "Niveau réservoir", "62%"),
            _infoCard(Icons.thermostat, "Température", "23°C"),
            _infoCard(Icons.air, "Humidité", "55%"),
            _infoCard(Icons.pets, "Présence animale", "Oui"),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 100),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ControlScreen()),
                );
              },
              child: Text("Distribuer maintenant"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Tableau de bord',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Planification',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistiques',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              // Déjà sur le dashboard
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ScheduleScreen()),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => StatsScreen()),
              );
              break;
          }
        },
      ),
    );
  }

  Widget _infoCard(IconData icon, String title, String value) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 35, color: Colors.orange),
        title: Text(title),
        trailing: Text(value,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

