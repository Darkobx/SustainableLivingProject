/// A logged waste-management action (recycling, composting, landfill, reuse).
class WasteEntry {
  final String id;
  final String stream; // Recycle, Compost, Landfill, Reuse
  final String label;
  final double kg;
  final DateTime date;

  const WasteEntry({
    required this.id,
    required this.stream,
    required this.label,
    required this.kg,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'stream': stream,
        'label': label,
        'kg': kg,
        'date': date.toIso8601String(),
      };

  factory WasteEntry.fromJson(Map<String, dynamic> json) => WasteEntry(
        id: json['id'] as String,
        stream: json['stream'] as String,
        label: json['label'] as String,
        kg: (json['kg'] as num).toDouble(),
        date: DateTime.parse(json['date'] as String),
      );
}
