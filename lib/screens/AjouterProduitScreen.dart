import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AjouterProduitScreen extends StatefulWidget {
  const AjouterProduitScreen({super.key});

  @override
  State<AjouterProduitScreen> createState() => _AjouterProduitScreenState();
}

class _AjouterProduitScreenState extends State<AjouterProduitScreen> {
  final _formKey = GlobalKey<FormState>();

  String nom = '';
  String categorie = 'Pneu';
  List<String> vehicules = [];
  int quantite = 0;
  double prixAchat = 0;
  double prixVente = 0;
  int seuilMin = 1;

  final TextEditingController vehiculeController = TextEditingController();

  final List<String> categories = [
    'Pneu',
    'Batterie',
    'Filtre',
    'Huile',
    'Freins',
  ];

  final databaseReference = FirebaseDatabase.instance.ref();

  void enregistrerProduit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (vehicules.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ajoutez au moins un véhicule.")),
        );
        return;
      }

      String produitId = databaseReference.child('produits').push().key!;

      databaseReference.child('produits/$produitId').set({
        'nom': nom,
        'categorie': categorie,
        'vehicules': vehicules,
        'quantite': quantite,
        'prixAchat': prixAchat,
        'prixVente': prixVente,
        'seuilMin': seuilMin,
      });

      print("✅ Produit ajouté : $nom - $categorie - $quantite unités");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Produit ajouté avec succès !')),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter un produit"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Card(
              elevation: 6,
              shadowColor: Colors.orange.shade200,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Informations du produit",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    _buildInput(
                      label: 'Nom du produit',
                      onSave: (v) => nom = v!,
                      validator: (v) => v!.isEmpty ? "Champ requis" : null,
                    ),
                    const SizedBox(height: 12),

                    DropdownButtonFormField(
                      value: categorie,
                      items:
                          categories
                              .map(
                                (c) =>
                                    DropdownMenuItem(value: c, child: Text(c)),
                              )
                              .toList(),
                      onChanged: (value) => setState(() => categorie = value!),
                      decoration: _inputDecoration("Catégorie"),
                    ),
                    const SizedBox(height: 12),

                    // Champs de véhicule multi-marques
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Véhicules compatibles",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: vehiculeController,
                                decoration: _inputDecoration("Nom du véhicule"),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                final v = vehiculeController.text.trim();
                                if (v.isNotEmpty && !vehicules.contains(v)) {
                                  setState(() {
                                    vehicules.add(v);
                                    vehiculeController.clear();
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          children:
                              vehicules
                                  .map(
                                    (v) => Chip(
                                      label: Text(v),
                                      deleteIcon: const Icon(Icons.close),
                                      onDeleted: () {
                                        setState(() {
                                          vehicules.remove(v);
                                        });
                                      },
                                    ),
                                  )
                                  .toList(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    _buildInput(
                      label: 'Quantité',
                      inputType: TextInputType.number,
                      onSave: (v) => quantite = int.parse(v!),
                    ),
                    const SizedBox(height: 12),

                    _buildInput(
                      label: "Prix d'achat (DA)",
                      inputType: TextInputType.number,
                      onSave: (v) => prixAchat = double.parse(v!),
                    ),
                    const SizedBox(height: 12),

                    _buildInput(
                      label: "Prix de vente (DA)",
                      inputType: TextInputType.number,
                      onSave: (v) => prixVente = double.parse(v!),
                    ),
                    const SizedBox(height: 12),

                    _buildInput(
                      label: "Seuil minimum (alerte)",
                      inputType: TextInputType.number,
                      onSave: (v) => seuilMin = int.parse(v!),
                    ),
                    const SizedBox(height: 24),

                    ElevatedButton.icon(
                      onPressed: enregistrerProduit,
                      icon: const Icon(Icons.add_box_rounded),
                      label: const Text("Ajouter"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        textStyle: const TextStyle(fontSize: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInput({
    required String label,
    required void Function(String?) onSave,
    TextInputType inputType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      decoration: _inputDecoration(label),
      keyboardType: inputType,
      onSaved: onSave,
      validator: validator,
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      filled: true,
      fillColor: Colors.orange.shade50,
    );
  }
}
