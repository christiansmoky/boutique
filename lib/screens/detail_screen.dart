import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/panier_controller.dart';
import '../models/product.dart';
import '../services/product_api.dart';
import '../widgets/ecran_erreur.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.id});

  final int id;

  @override
  State<DetailScreen> createState() => _DetailState();
}

class _DetailState extends State<DetailScreen> {
  Product? _produit;
  String? _erreur;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    try {
      final p = await Get.find<ProductApi>().fetchOne(widget.id);
      if (!mounted) return; // l'écran existe-t-il encore ?
      setState(() => _produit = p);
    } catch (_) {
      if (!mounted) return;
      setState(() => _erreur = 'Impossible de charger ce produit');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _produit;
    final e = _erreur;

    Widget corps;
    if (e != null) {
      corps = EcranErreur(
        message: e,
        onRetry: () {
          setState(() => _erreur = null);
          _charger();
        },
      );
    } else if (p == null) {
      corps = const Center(child: CircularProgressIndicator());
    } else {
      corps = ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            p.image,
            height: 220,
            errorBuilder: (c, e, s) =>
                const Icon(Icons.image_not_supported, size: 64),
          ),
          const SizedBox(height: 16),
          Text(p.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text('Prix : ${p.price.toStringAsFixed(2)} \$'),
          Text('Note : ${p.rate} / 5'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Get.find<PanierController>().ajouter(p);
              Get.snackbar('Panier', 'Produit ajouté');
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Ajouter au panier'),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Détail')),
      body: corps,
    );
  }
}
