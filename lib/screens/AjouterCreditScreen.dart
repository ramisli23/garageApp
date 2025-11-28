import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AjouterCreditScreen extends StatefulWidget {
  const AjouterCreditScreen({super.key});

  @override
  State<AjouterCreditScreen> createState() => _AjouterCreditScreenState();
}

class _AjouterCreditScreenState extends State<AjouterCreditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _montantTotalController = TextEditingController();
  final _montantPayeController = TextEditingController();

  String nomClient = '';
  double montantTotal = 0;
  double montantPaye = 0;
  String description = '';

  double get reste => montantTotal - montantPaye;

  @override
  void dispose() {
    _montantTotalController.dispose();
    _montantPayeController.dispose();
    super.dispose();
  }

  void _updateReste() {
    setState(() {});
  }

  void enregistrerCredit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      debugPrint(
        "💳 Crédit ajouté pour $nomClient | "
        "Total: ${NumberFormat.currency(locale: 'fr', symbol: 'DA').format(montantTotal)} | "
        "Payé: ${NumberFormat.currency(locale: 'fr', symbol: 'DA').format(montantPaye)} | "
        "Reste: ${NumberFormat.currency(locale: 'fr', symbol: 'DA').format(reste)}",
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Crédit enregistré avec succès !'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.deepOrange,
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter un crédit"),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Nom du client",
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        style: theme.textTheme.bodyLarge,
                        onSaved: (value) => nomClient = value!,
                        validator:
                            (value) =>
                                value!.isEmpty ? "Ce champ est requis" : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _montantTotalController,
                        decoration: InputDecoration(
                          labelText: "Montant total (DA)",
                          prefixIcon: const Icon(Icons.attach_money),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        style: theme.textTheme.bodyLarge,
                        onChanged: (_) => _updateReste(),
                        onSaved:
                            (value) =>
                                montantTotal = double.parse(
                                  value!.isEmpty ? '0' : value,
                                ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _montantPayeController,
                        decoration: InputDecoration(
                          labelText: "Montant payé (DA)",
                          prefixIcon: const Icon(Icons.payment),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        style: theme.textTheme.bodyLarge,
                        onChanged: (_) => _updateReste(),
                        onSaved:
                            (value) =>
                                montantPaye = double.parse(
                                  value!.isEmpty ? '0' : value,
                                ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Description (optionnel)",
                          prefixIcon: const Icon(Icons.description),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        maxLines: 2,
                        style: theme.textTheme.bodyLarge,
                        onSaved: (value) => description = value ?? '',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color:
                      reste > 0
                          ? Colors.orange.withOpacity(0.1)
                          : Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: reste > 0 ? Colors.orange : Colors.green,
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      "Reste à payer",
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${NumberFormat.currency(locale: 'fr', symbol: 'DA').format(reste)}",
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: reste > 0 ? Colors.orange : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (reste > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          "Le client doit encore payer ${NumberFormat.currency(locale: 'fr', symbol: 'DA').format(reste)}",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.orange,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    if (reste <= 0 && montantTotal > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          "Le crédit est entièrement payé",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.green,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: enregistrerCredit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  "ENREGISTRER LE CRÉDIT",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
