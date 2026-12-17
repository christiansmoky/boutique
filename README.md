# TD Flutter : Application Boutique

## Informations des étudiants

- **Filière :** MIAGE (Licence 3)
- **Lien GitHub :** https://github.com/christiansmoky/boutique

| Nom et prénoms | Filière | Groupe |
|---|---|---|
| BOMISSO Dogbé Christian Valère | MIAGE | Groupe 1 |
| DAYORO Gbaza Charles Othniel | MIAGE | Groupe 1 |
| NOGBOU Agniman Marie Philomène | MIAGE | GROUPE 3 |

## Description

Application mobile Android développée avec Flutter. Elle consomme l'API REST
[fakestoreapi.com](https://fakestoreapi.com/products) et gère l'état avec GetX.

## Fonctionnalités

- Liste des produits avec image, titre et prix
- Chargement avec indicateur, écran d'erreur et bouton « Réessayer »
- Tirer vers le bas pour rafraîchir la liste
- Écran de détail d'un produit (image, titre, prix, note)
- Favoris : cœur sur chaque carte et compteur dans la barre d'application
- Panier : ajout, augmentation et diminution de la quantité, total, compteur

## Architecture

```
lib/
  main.dart                    point d'entrée, GetMaterialApp, AppBinding
  models/                      Product, LignePanier
  services/product_api.dart    requêtes HTTP (http)
  controllers/                 ProductController, FavorisController, PanierController (GetX)
  screens/                     liste, détail, panier
  widgets/                     CarteProduit, EcranErreur
test/                          tests unitaires (MockClient, panier, favoris)
```

## Technologies

- Flutter et Dart
- Paquet `http` (requêtes réseau)
- Paquet `get` (GetX : état, injection de dépendances, navigation)

## Lancer le projet

```bash
flutter pub get
flutter run
```

Pour générer l'APK de la version release :

```bash
flutter build apk --release
```

## Tests

```bash
flutter test
```

Les tests s'exécutent sans connexion Internet grâce à un `MockClient`.
