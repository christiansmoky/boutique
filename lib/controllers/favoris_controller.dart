import 'package:get/get.dart';

class FavorisController extends GetxController {
  final ids = <int>{}.obs; // RxSet<int>

  bool estFavori(int id) => ids.contains(id);
  int get nombre => ids.length;

  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id); // retire, sinon ajoute
  }
}
