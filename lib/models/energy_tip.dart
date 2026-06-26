/// A practical energy-conservation tip for the home.
class EnergyTip {
  final String id;
  final String title;
  final String description;
  final String category; // Heating & Cooling, Appliances, Lighting, Renewable
  final String impact; // Low, Medium, High estimated saving
  final String estSaving; // human-readable saving estimate

  const EnergyTip({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.impact,
    required this.estSaving,
  });
}
