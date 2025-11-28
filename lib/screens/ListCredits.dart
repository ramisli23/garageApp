// ignore: file_names
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:garage/screens/SuiviCreditScreen.dart';
import 'suivi_credit_screen.dart';

class ListeCreditsScreen extends StatelessWidget {
  const ListeCreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> credits = [
      {
        "nomClient": "Ahmed B.",
        "montant": 25000.0,
        "telephone": "0551 23 45 67",
      },
      {
        "nomClient": "Fatima L.",
        "montant": 15000.0,
        "telephone": "0770 11 22 33",
      },
      {
        "nomClient": "Yacine M.",
        "montant": 30000.0,
        "telephone": "0662 98 76 54",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des crédits"),
        backgroundColor: Colors.deepOrange,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: credits.length,
        itemBuilder: (context, index) {
          final credit = credits[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.deepOrange.shade100,
                        child: const Icon(
                          Icons.person,
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              credit['nomClient'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.phone,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  credit['telephone'],
                                  style: TextStyle(color: Colors.grey.shade700),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 18),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) => SuiviCreditScreen(
                                    nomClient: credit['nomClient'],
                                    montantTotal: credit['montant'],
                                  ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Montant total :",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        "${credit['montant']} DA",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
