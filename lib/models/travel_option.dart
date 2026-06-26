/// An eco-travel suggestion (transport mode or sustainable travel tip).
class TravelOption {
  final String id;
  final String title;
  final String description;
  final String mode; // Public Transit, Cycling, Carpool, Rail, Stay, Walking
  final double co2PerKm; // kg CO2 per passenger km (0 for walking/cycling)
  final List<String> tags;

  const TravelOption({
    required this.id,
    required this.title,
    required this.description,
    required this.mode,
    required this.co2PerKm,
    required this.tags,
  });
}
