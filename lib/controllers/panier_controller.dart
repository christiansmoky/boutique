import 'package:get/get.dart';
import '../models/ligne_panier.dart';
import '../models/product.dart';

class PanierController extends GetxController {
  final lignes = <LignePanier>[].obs;

  int get nombre => lignes.fold<int>(0, (n, l) => n + l.quantite);
  double get total =>
      lignes.fold<double>(0, (s, l) => s + l.produit.price * l.quantite);

  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) {
      lignes.add(LignePanier(p, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  void retirer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  void vider() => lignes.clear();
}
