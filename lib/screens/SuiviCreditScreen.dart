// ignore: file_names
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SuiviCreditScreen extends StatefulWidget {
  final String nomClient;
  final double montantTotal;

  const SuiviCreditScreen({
    super.key,
    required this.nomClient,
    required this.montantTotal,
  });

  @override
  State<SuiviCreditScreen> createState() => _SuiviCreditScreenState();
}

class _SuiviCreditScreenState extends State<SuiviCreditScreen> {
  List<Map<String, dynamic>> paiements = [];
  double get totalPaye =>
      paiements.fold(0, (sum, p) => sum + (p["montant"] as double));
  double get reste => widget.montantTotal - totalPaye;

  void ajouterPaiement() {
    double montant = 0;
    final formatter = NumberFormat.currency(locale: 'fr', symbol: 'DA');

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text(
              "Nouveau paiement",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "Montant",
                    prefixIcon: const Icon(Icons.attach_money),
                    suffixText: 'DA',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  onChanged: (val) => montant = double.tryParse(val) ?? 0,
                ),
                const SizedBox(height: 10),
                Text(
                  "Reste à payer: ${formatter.format(reste)}",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("ANNULER"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  if (montant > 0 && montant <= reste) {
                    setState(() {
                      paiements.add({
                        "montant": montant,
                        "date": DateTime.now(),
                      });
                    });
                    Navigator.pop(context);
                  }
                },
                child: const Text(
                  "CONFIRMER",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildStatusIndicator() {
    final theme = Theme.of(context);
    if (reste <= 0) {
      return Chip(
        label: const Text("COMPLET"),
        backgroundColor: Colors.green.withOpacity(0.2),
        avatar: const Icon(Icons.check_circle, color: Colors.green),
      );
    } else if (reste < widget.montantTotal) {
      return Chip(
        label: Text(
          "${(totalPaye / widget.montantTotal * 100).toStringAsFixed(1)}% PAYÉ",
        ),
        backgroundColor: Colors.orange.withOpacity(0.2),
        avatar: const Icon(Icons.timelapse, color: Colors.orange),
      );
    }
    return Chip(
      label: const Text("NON PAYÉ"),
      backgroundColor: Colors.red.withOpacity(0.2),
      avatar: const Icon(Icons.warning, color: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(locale: 'fr', symbol: 'DA');
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Suivi de crédit"),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.person_outline, color: theme.primaryColor),
                        const SizedBox(width: 10),
                        Text(
                          widget.nomClient,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: totalPaye / widget.montantTotal,
                        backgroundColor: Colors.grey.shade200,
                        color: Colors.deepOrange,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Total", style: theme.textTheme.bodySmall),
                            Text(formatter.format(widget.montantTotal)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Payé", style: theme.textTheme.bodySmall),
                            Text(formatter.format(totalPaye)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Reste", style: theme.textTheme.bodySmall),
                            Text(formatter.format(reste)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Center(child: _buildStatusIndicator()),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.history, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        "Historique des paiements",
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child:
                        paiements.isEmpty
                            ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.payment,
                                  size: 40,
                                  color: Colors.grey.shade400,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "Aucun paiement enregistré",
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                              ],
                            )
                            : ListView.separated(
                              itemCount: paiements.length,
                              separatorBuilder:
                                  (_, i) => const Divider(height: 1),
                              itemBuilder: (_, index) {
                                final p = paiements[index];
                                return ListTile(
                                  leading: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.deepOrange.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.currency_exchange,
                                      color: Colors.deepOrange,
                                    ),
                                  ),
                                  title: Text(
                                    formatter.format(p["montant"]),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  subtitle: Text(
                                    DateFormat(
                                      'dd MMM yyyy - HH:mm',
                                    ).format(p["date"]),
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () {
                                      setState(() => paiements.removeAt(index));
                                    },
                                  ),
                                );
                              },
                            ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: ajouterPaiement,
        icon: const Icon(Icons.add),
        label: const Text("Ajouter paiement"),
        backgroundColor: Colors.deepOrange,
        elevation: 2,
      ),
    );
  }
}
