/// An eco-friendly product recommendation.
class EcoProduct {
  final String id;
  final String name;
  final String category; // Kitchen, Personal Care, Home, Food, Appliances
  final String description;
  final double price;
  final double rating; // 0-5
  final List<String> ecoLabels; // e.g. Fair Trade, Energy Star
  final String imageUrl;

  const EcoProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.ecoLabels,
    required this.imageUrl,
  });
}
