import 'package:flutter/material.dart';

class VentePneuPage extends StatefulWidget {
  @override
  _VentePneuPageState createState() => _VentePneuPageState();
}

class _VentePneuPageState extends State<VentePneuPage> {
  final _formKey = GlobalKey<FormState>();

  String nomPneu = '';
  int quantite = 1;
  double prixUnitaire = 0;
  bool montageInclus = false;
  double coutMontage = 0;

  void _soumettreFormulaire() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      double total =
          (quantite * prixUnitaire) + (montageInclus ? coutMontage : 0);

      // Simule un enregistrement dans la base de données
      print('✅ Vente enregistrée :');
      print('Pneu: $nomPneu');
      print('Quantité: $quantite');
      print('Prix unitaire: $prixUnitaire DA');
      print('Montage inclus: $montageInclus');
      if (montageInclus) print('Coût de montage: $coutMontage DA');
      print('Total: $total DA');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ Vente enregistrée avec succès.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🛞 Vente de pneu'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Nom du pneu'),
                onSaved: (value) => nomPneu = value!,
                validator: (value) => value!.isEmpty ? 'Nom requis' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Quantité'),
                keyboardType: TextInputType.number,
                initialValue: '1',
                onSaved: (value) => quantite = int.parse(value!),
                validator:
                    (value) =>
                        int.tryParse(value!) == null
                            ? 'Entrez un nombre'
                            : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Prix unitaire (DA)'),
                keyboardType: TextInputType.number,
                onSaved: (value) => prixUnitaire = double.parse(value!),
                validator:
                    (value) =>
                        double.tryParse(value!) == null
                            ? 'Entrez un montant'
                            : null,
              ),
              CheckboxListTile(
                title: Text("Inclure montage ?"),
                value: montageInclus,
                onChanged: (value) => setState(() => montageInclus = value!),
              ),
              if (montageInclus)
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Coût de montage (DA)',
                  ),
                  keyboardType: TextInputType.number,
                  onSaved: (value) => coutMontage = double.parse(value!),
                  validator: (value) {
                    if (montageInclus && (value == null || value.isEmpty)) {
                      return 'Entrez le coût de montage';
                    }
                    return null;
                  },
                ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _soumettreFormulaire,
                child: Text('💾 Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
