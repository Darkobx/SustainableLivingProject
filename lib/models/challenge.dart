/// A sustainable-living challenge users can join and track progress on.
class Challenge {
  final String id;
  final String title;
  final String description;
  final String category; // Waste, Energy, Food, Water, Transport
  final int durationDays;
  final String difficulty; // Easy, Medium, Hard

  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.durationDays,
    required this.difficulty,
  });
}

/// Mutable, persisted progress for a challenge the user has joined.
class ChallengeProgress {
  final String challengeId;
  int completedDays;
  bool joined;

  ChallengeProgress({
    required this.challengeId,
    this.completedDays = 0,
    this.joined = true,
  });

  Map<String, dynamic> toJson() => {
        'challengeId': challengeId,
        'completedDays': completedDays,
        'joined': joined,
      };

  factory ChallengeProgress.fromJson(Map<String, dynamic> json) =>
      ChallengeProgress(
        challengeId: json['challengeId'] as String,
        completedDays: json['completedDays'] as int? ?? 0,
        joined: json['joined'] as bool? ?? true,
      );
}
