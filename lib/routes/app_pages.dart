import 'package:get/get.dart';

import '../screens/login/login_view.dart';
import '../screens/character/character_view.dart';
import '../screens/character/detail_character_view.dart';
import '../screens/spells/spells_view.dart';
import '../screens/favorite/favorite_spell_view.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
    ),
    GetPage(
      name: AppRoutes.character,
      page: () => CharacterView(),
    ),
    GetPage(
      name: AppRoutes.detailCharacter,
      page: () => DetailCharacterView(),
    ),
    GetPage(
      name: AppRoutes.spells,
      page: () => SpellsView(),
    ),
    GetPage(
      name: AppRoutes.favorite,
      page: () => FavoriteSpellView(),
    ),
  ];
}