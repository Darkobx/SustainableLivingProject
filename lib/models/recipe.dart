/// A sustainable recipe with plant-based / low-footprint focus.
class Recipe {
  final String id;
  final String title;
  final String description;
  final String category; // Breakfast, Lunch, Dinner, Snack
  final List<String> tags; // Vegan, Vegetarian, Local, Seasonal, Low-waste
  final int prepMinutes;
  final String carbonScore; // Low, Medium
  final List<String> ingredients;
  final List<String> steps;
  final String imageUrl;

  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.tags,
    required this.prepMinutes,
    required this.carbonScore,
    required this.ingredients,
    required this.steps,
    required this.imageUrl,
  });
}
