import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ProductDetailScreen extends StatefulWidget {
  final String produitId;

  const ProductDetailScreen({super.key, required this.produitId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final DatabaseReference _produitsRef = FirebaseDatabase.instance.ref().child(
    'produits',
  );

  Map<String, dynamic>? produitDetails;

  @override
  void initState() {
    super.initState();
    _chargerProduitDetails();
  }

  void _chargerProduitDetails() {
    _produitsRef.child(widget.produitId).onValue.listen((event) {
      final data = event.snapshot.value;
      if (data != null && data is Map) {
        setState(() {
          produitDetails = Map<String, dynamic>.from(data);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (produitDetails == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Détails du produit"),
          backgroundColor: Colors.deepOrange,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final nom = produitDetails!['nom'] ?? 'Sans nom';
    final categorie = produitDetails!['categorie'] ?? 'N/A';
    final quantite = produitDetails!['quantite'] ?? 0;
    final vehicules = produitDetails!['vehicules'] ?? [];
    final prixAchat = produitDetails!['prixAchat'] ?? 0.0;
    final prixVente = produitDetails!['prixVente'] ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails du produit"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildSectionTitle('Nom du produit'),
            _buildInfoRow('Nom', nom),
            const SizedBox(height: 10),
            _buildInfoRow('Catégorie', categorie),
            const SizedBox(height: 10),
            _buildInfoRow('Quantité en stock', '$quantite unités'),
            const SizedBox(height: 20),
            _buildSectionTitle('Prix'),
            _buildInfoRow('Prix d\'achat', '$prixAchat DA'),
            _buildInfoRow('Prix de vente', '$prixVente DA'),
            const SizedBox(height: 20),
            _buildSectionTitle('Véhicules compatibles'),
            const SizedBox(height: 10),
            if (vehicules.isEmpty)
              const Text(
                'Aucun véhicule compatible.',
                style: TextStyle(fontSize: 16),
              )
            else
              for (int i = 0; i < vehicules.length; i++)
                Text('voiture N ${i + 1} ' + vehicules[i]),
          ],
        ),
      ),
    );
  }

  // Méthode pour afficher un titre de section
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrangeAccent,
          ),
        ),
      ),
    );
  }

  // Méthode pour afficher une ligne d'information
  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
