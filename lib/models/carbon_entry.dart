/// A single logged activity that contributes to the user's carbon footprint.
class CarbonEntry {
  final String id;
  final String category; // Transportation, Energy, Food, Shopping
  final String label;
  final double amount; // the input value (km, kWh, meals...)
  final double kgCo2; // computed CO2 estimate in kg
  final DateTime date;

  const CarbonEntry({
    required this.id,
    required this.category,
    required this.label,
    required this.amount,
    required this.kgCo2,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'label': label,
        'amount': amount,
        'kgCo2': kgCo2,
        'date': date.toIso8601String(),
      };

  factory CarbonEntry.fromJson(Map<String, dynamic> json) => CarbonEntry(
        id: json['id'] as String,
        category: json['category'] as String,
        label: json['label'] as String,
        amount: (json['amount'] as num).toDouble(),
        kgCo2: (json['kgCo2'] as num).toDouble(),
        date: DateTime.parse(json['date'] as String),
      );
}

/// Emission factors (kg CO2 per unit) used to estimate footprint from inputs.
class CarbonFactor {
  final String category;
  final String label;
  final String unit;
  final double factor; // kg CO2 per unit

  const CarbonFactor(this.category, this.label, this.unit, this.factor);
}
