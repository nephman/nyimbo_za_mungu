import 'package:shared_preferences/shared_preferences.dart';

class FavoritesRepository {
  static const _key = 'favorite_song_ids';

  Future<Set<String>> load() async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_key) ?? <String>[];
    return list.toSet();
  }

  Future<void> save(Set<String> ids) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setStringList(_key, ids.toList());
  }
}
