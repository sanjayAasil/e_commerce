import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouritesProvider extends ChangeNotifier {
  static const _key = 'favourite_ids';

  final SharedPreferences prefs;
  Set<String> _favouriteIds = {};

  FavouritesProvider(this.prefs) {
    final list = prefs.getStringList(_key) ?? [];
    _favouriteIds = list.toSet();
  }

  bool isFavourite(String id) => _favouriteIds.contains(id);

  void toggleFavourite(String id) {
    if (_favouriteIds.contains(id)) {
      _favouriteIds.remove(id);
    } else {
      _favouriteIds.add(id);
    }
    prefs.setStringList(_key, _favouriteIds.map((e) => e.toString()).toList());
    notifyListeners();
  }

  List<String> get favouriteIds => _favouriteIds.toList();
}
