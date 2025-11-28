import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'productdetail.dart'; // Importer la page de détails

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final DatabaseReference _produitsRef = FirebaseDatabase.instance.ref().child(
    'produits',
  );

  List<Map<String, dynamic>> produits = [];
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    _chargerProduits();
  }

  void _chargerProduits() {
    _produitsRef.onValue.listen((event) {
      final data = event.snapshot.value;
      if (data != null && data is Map) {
        final List<Map<String, dynamic>> loadedProduits = [];
        data.forEach((key, value) {
          if (value is Map) {
            final nom = value['nom'] ?? 'Sans nom';
            final categorie = value['categorie'] ?? '';
            final type = "$nom $categorie";

            final quantite = value['quantite'] ?? 0;
            final prix = value['prixVente']?.toString() ?? '0';

            if (value['vehicules'] is List) {
              for (var vehicule in value['vehicules']) {
                loadedProduits.add({
                  'id': key, // Ajout de l'ID du produit
                  'type': type,
                  'vehicule': vehicule,
                  'quantite': quantite,
                  'prix': prix,
                });
              }
            } else {
              loadedProduits.add({
                'id': key, // Ajout de l'ID du produit
                'type': type,
                'vehicule': value['vehicule'] ?? 'N/A',
                'quantite': quantite,
                'prix': prix,
              });
            }
          }
        });
        setState(() {
          produits = loadedProduits;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredStock =
        produits.where((item) {
          final type = item['type'].toString().toLowerCase();
          final vehicule = item['vehicule'].toString().toLowerCase();
          return type.contains(searchQuery.toLowerCase()) ||
              vehicule.contains(searchQuery.toLowerCase());
        }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Stock des Produits",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'Special Gothic Expanded One',
            fontSize: 18,
            fontVariations: [
              FontVariation('ital', 0),
              FontVariation('wght', 400),
            ],
          ),
        ),
        backgroundColor: Colors.deepOrange,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Rechercher un produit ou véhicule...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child:
                filteredStock.isEmpty
                    ? const Center(child: Text("Aucun produit trouvé."))
                    : ListView.builder(
                      itemCount: filteredStock.length,
                      itemBuilder: (context, index) {
                        final produit = filteredStock[index];
                        return Card(
                          margin: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: ListTile(
                            leading: Image.asset("assets/boy-iso-color.png"),

                            title: Text(produit["type"]),
                            subtitle: Text("Véhicule : ${produit['vehicule']}"),
                            trailing: Text(
                              '${produit['quantite']}x',
                              style: const TextStyle(
                                fontFamily: 'Special Gothic Expanded One',
                                fontSize: 18,
                                fontVariations: [
                                  FontVariation('ital', 0),
                                  FontVariation('wght', 400),
                                ],
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            onTap: () {
                              // Naviguer vers la page de détails
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => ProductDetailScreen(
                                        produitId: produit['id'],
                                      ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
