import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String key = 'favorites';

  // Read all saved favorites
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(key) ?? [];

    List<Meal> meals = [];
    for (final text in saved) {
      meals.add(Meal.fromJson(jsonDecode(text)));
    }
    return meals;
  }

  // Is this meal already saved?
  Future<bool> isFavorite(String id) async {
    final meals = await getFavorites();
    for (final meal in meals) {
      if (meal.id == id) {
        return true;
      }
    }
    return false;
  }

  // Add the meal if it is not saved, remove it if it is saved
  Future<void> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(key) ?? [];

    List<String> updated = [];
    bool found = false;

    for (final text in saved) {
      final savedMeal = Meal.fromJson(jsonDecode(text));
      if (savedMeal.id == meal.id) {
        found = true; // skip it = remove it
      } else {
        updated.add(text);
      }
    }

    if (!found) {
      updated.add(jsonEncode(meal.toJson()));
    }

    await prefs.setStringList(key, updated);
  }
}
