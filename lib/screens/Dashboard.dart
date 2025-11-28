import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  final Map<String, dynamic> dashboardData = const {
    "today": {"vente": 8000, "achat": 3000, "travail": 2500},
    "week": {"vente": 54000, "achat": 21000, "travail": 12000},
    "month": {"vente": 200000, "achat": 75000, "travail": 40000},
    "year": {"vente": 2100000, "achat": 900000, "travail": 500000},
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            const Text(
              "Bénéfices",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            buildStatCard("Aujourd'hui", dashboardData["today"]),
            buildStatCard("Cette semaine", dashboardData["week"]),
            buildStatCard("Ce mois", dashboardData["month"]),
            buildStatCard("Cette année", dashboardData["year"]),
            const SizedBox(height: 24),
            const Text(
              "Graphique annuel",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(height: 200, child: BarChart(_buildBarData())),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard(String title, Map<String, dynamic> data) {
    final total = data["vente"] - data["achat"] + data["travail"];
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Ventes : ${data["vente"]} DA"),
            Text("Achats : ${data["achat"]} DA"),
            Text("Travail : ${data["travail"]} DA"),
            const SizedBox(height: 8),
            Text(
              "➡️ Bénéfice net : ${data["vente"] - data["achat"] + data["travail"]} DA",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartData _buildBarData() {
    final year = dashboardData["year"];
    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: year["vente"].toDouble() * 1.2,
      barTouchData: BarTouchData(enabled: true),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              switch (value.toInt()) {
                case 0:
                  return const Text("Ventes");
                case 1:
                  return const Text("Achats");
                case 2:
                  return const Text("Travail");
                default:
                  return const Text("");
              }
            },
          ),
        ),
      ),
      barGroups: [
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(toY: year["vente"].toDouble(), color: Colors.green),
          ],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [
            BarChartRodData(toY: year["achat"].toDouble(), color: Colors.red),
          ],
        ),
        BarChartGroupData(
          x: 2,
          barRods: [
            BarChartRodData(
              toY: year["travail"].toDouble(),
              color: Colors.blue,
            ),
          ],
        ),
      ],
    );
  }
}
