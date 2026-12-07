import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  bool isLoading = true;
  String? errorMessage;
  Meal? meal;
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  Future<void> loadMeal() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await api.fetchMealDetail(widget.mealId);
      final saved = await storage.isFavorite(widget.mealId);
      if (!mounted) return;
      setState(() {
        meal = result;
        isFav = saved;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Could not load meal details. Please check your internet connection.';
        isLoading = false;
      });
    }
  }

  Future<void> onFavoritePressed() async {
    await storage.toggleFavorite(meal!);
    if (!mounted) return;
    setState(() {
      isFav = !isFav;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Details'),
        actions: [
          if (meal != null)
            IconButton(
              onPressed: onFavoritePressed,
              icon: isFav
                  ? const Icon(Icons.favorite, color: Colors.red)
                  : const Icon(Icons.favorite_border),
            ),
        ],
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    // 1. Loading state
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // 2. Error state
    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: loadMeal, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }

    // 3. Data state
    final m = meal!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            m.thumbnail,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image, size: 100),
          ),
          const SizedBox(height: 16),
          Text(
            m.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Category: ${m.category}'),
          Text('Area: ${m.area}'),
          const SizedBox(height: 16),
          const Text(
            'Ingredients',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          for (final ingredient in m.ingredients) Text('• $ingredient'),
          const SizedBox(height: 16),
          const Text(
            'Instructions',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(m.instructions),
        ],
      ),
    );
  }
}
