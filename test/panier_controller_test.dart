import 'package:flutter_test/flutter_test.dart';
import 'package:boutique/controllers/favoris_controller.dart';
import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/models/product.dart';

void main() {
  const sac = Product(
      id: 1,
      title: 'Sac',
      price: 35,
      category: 'bags',
      image: '',
      rate: 4.5);

  test('ajouter deux fois donne une quantité de 2', () {
    final p = PanierController();
    p.ajouter(sac);
    p.ajouter(sac);
    expect(p.lignes.single.quantite, 2);
    expect(p.total, 70.0);
  });

  test('retirer la dernière unité supprime la ligne', () {
    final p = PanierController()..ajouter(sac);
    p.retirer(sac);
    expect(p.lignes, isEmpty);
  });

  test('basculer ajoute puis retire un favori', () {
    final f = FavorisController();
    f.basculer(1);
    expect(f.estFavori(1), isTrue);
    expect(f.nombre, 1);
    f.basculer(1);
    expect(f.estFavori(1), isFalse);
  });
}
