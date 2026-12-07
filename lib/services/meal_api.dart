import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Get all categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load categories (code ${response.statusCode})',
      );
    }

    final data = jsonDecode(response.body);
    final List? list = data['categories'];

    if (list == null) {
      return [];
    }

    return list.map((item) => Category.fromJson(item)).toList();
  }

  // Get meals of one category
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeComponent(category)}',
    );
    return _getMeals(url, 'Failed to load meals');
  }

  // Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeComponent(query)}',
    );
    return _getMeals(url, 'Failed to search meals');
  }

  // Get full details of one meal
  Future<Meal> fetchMealDetail(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=${Uri.encodeComponent(id)}');
    final meals = await _getMeals(url, 'Failed to load meal details');

    if (meals.isEmpty) {
      throw Exception('Meal not found');
    }

    return meals.first;
  }

  // Helper: calls the url and turns the "meals" list into Meal objects
  Future<List<Meal>> _getMeals(Uri url, String errorMessage) async {
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('$errorMessage (code ${response.statusCode})');
    }

    final data = jsonDecode(response.body);
    final List? list = data['meals'];

    if (list == null) {
      return [];
    }

    return list.map((item) => Meal.fromJson(item)).toList();
  }
}
