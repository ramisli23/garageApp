import 'package:flutter/material.dart';
import 'package:garage/screens/AjouterCreditScreen.dart';
import 'package:garage/screens/AjouterProduitScreen.dart';
import 'package:garage/screens/Dashboard.dart';
import 'package:garage/screens/ListCredits.dart';
import 'package:garage/screens/VentePneuPage.dart';
import 'package:garage/screens/stockscreen.dart';

class HomeGarageScreen extends StatelessWidget {
  const HomeGarageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      appBar: AppBar(
        title: const Text("Garage Manager"),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          children: [
            buildMenuItem(
              context,
              icon: Icons.directions_car,
              label: "Véhicules",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => VentePneuPage()),
                );
                // Navigator.push to VehiculesScreen
              },
            ),
            buildMenuItem(
              context,
              icon: Icons.inventory,
              label: "Stock Pneus",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StockScreen()),
                );
              },
            ),

            buildMenuItem(
              context,
              icon: Icons.build,
              label: "Ajouter",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AjouterProduitScreen(),
                  ),
                );
              },
            ),
            buildMenuItem(
              context,
              icon: Icons.route,
              label: "Rondes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AjouterCreditScreen(),
                  ),
                );
              },
            ),
            buildMenuItem(
              context,
              icon: Icons.people,
              label: "Credits",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ListeCreditsScreen()),
                );

                // Navigator.push to EmployesScreen
              },
            ),
            buildMenuItem(
              context,
              icon: Icons.bar_chart,
              label: "Dashboard",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardScreen(),
                  ),
                );
                // Navigator.push to DashboardScreen
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.orange.shade100,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.deepOrange),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
