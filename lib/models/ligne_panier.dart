import 'product.dart';

/// Une ligne du panier : un produit et sa quantité (immuable).
class LignePanier {
  const LignePanier(this.produit, this.quantite);

  final Product produit;
  final int quantite;

  /// Renvoie une copie avec une autre quantité.
  LignePanier avec(int q) => LignePanier(produit, q);
}
