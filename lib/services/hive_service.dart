import 'package:hive/hive.dart';

class HiveService {

  static final box = Hive.box('favorite_spells');

  static void addFavorite(String spell) {
    box.put(spell, spell);
  }

  static void removeFavorite(String spell) {
    box.delete(spell);
  }

  static bool isFavorite(String spell) {
    return box.containsKey(spell);
  }

  static List getFavorites() {
    return box.values.toList();
  }
}