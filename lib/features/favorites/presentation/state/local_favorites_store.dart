import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../data/favorites_mock_data.dart';
import '../models/favorite_turf_item.dart';

final LocalFavoritesStore favoritesStore = LocalFavoritesStore._seeded();

class LocalFavoritesStore extends ChangeNotifier {
  LocalFavoritesStore._({required List<FavoriteTurfItem> initialItems})
    : _items = List<FavoriteTurfItem>.of(initialItems);

  factory LocalFavoritesStore._seeded() {
    return LocalFavoritesStore._(initialItems: favoriteTurfItems);
  }

  final List<FavoriteTurfItem> _items;

  UnmodifiableListView<FavoriteTurfItem> get items =>
      UnmodifiableListView(_items);

  UnmodifiableSetView<String> get favoriteIds =>
      UnmodifiableSetView(_items.map((item) => item.id).toSet());

  bool isFavorite(String turfId) {
    return _items.any((item) => item.id == turfId);
  }

  FavoriteTurfItem? favoriteForId(String turfId) {
    for (final item in _items) {
      if (item.id == turfId) {
        return item;
      }
    }

    return null;
  }

  int indexOfId(String turfId) {
    return _items.indexWhere((item) => item.id == turfId);
  }

  bool addFavorite(FavoriteTurfItem item, {int? atIndex}) {
    if (isFavorite(item.id)) {
      return false;
    }

    final insertIndex = atIndex == null
        ? 0
        : atIndex < 0
        ? 0
        : atIndex > _items.length
        ? _items.length
        : atIndex;
    _items.insert(insertIndex, item);
    notifyListeners();
    return true;
  }

  bool removeFavoriteById(String turfId) {
    final index = indexOfId(turfId);
    if (index == -1) {
      return false;
    }

    _items.removeAt(index);
    notifyListeners();
    return true;
  }

  bool toggleFavorite(FavoriteTurfItem item) {
    if (isFavorite(item.id)) {
      removeFavoriteById(item.id);
      return false;
    }

    addFavorite(item);
    return true;
  }
}
