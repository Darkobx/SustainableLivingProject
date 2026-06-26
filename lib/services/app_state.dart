import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';
import '../models/carbon_entry.dart';
import '../models/challenge.dart';
import '../models/forum_post.dart';
import '../models/waste_entry.dart';
import 'storage_service.dart';

/// App-wide state for everything the user creates or changes. Persisted to
/// shared_preferences so trackers and progress survive restarts.
class AppState extends ChangeNotifier {
  AppState(this._storage) {
    _load();
  }

  final StorageService _storage;

  // Storage keys
  static const _kCarbon = 'carbon_entries';
  static const _kWaste = 'waste_entries';
  static const _kChallenges = 'challenge_progress';
  static const _kForum = 'forum_posts';
  static const _kFavRecipes = 'favorite_recipes';

  final List<CarbonEntry> _carbon = [];
  final List<WasteEntry> _waste = [];
  final Map<String, ChallengeProgress> _challengeProgress = {};
  final List<ForumPost> _forum = [];
  final Set<String> _favoriteRecipes = {};

  // ---- Loading ---------------------------------------------------------
  void _load() {
    _carbon
      ..clear()
      ..addAll(_storage.readList(_kCarbon).map(CarbonEntry.fromJson));
    _waste
      ..clear()
      ..addAll(_storage.readList(_kWaste).map(WasteEntry.fromJson));

    final progress = _storage.readList(_kChallenges).map(ChallengeProgress.fromJson);
    _challengeProgress
      ..clear()
      ..addEntries(progress.map((p) => MapEntry(p.challengeId, p)));

    final storedForum = _storage.readList(_kForum);
    _forum
      ..clear()
      ..addAll(storedForum.isEmpty
          ? MockData.seedForumPosts()
          : storedForum.map(ForumPost.fromJson));

    _favoriteRecipes
      ..clear()
      ..addAll(_storage.readStringList(_kFavRecipes));

    notifyListeners();
  }

  // ---- Carbon footprint ------------------------------------------------
  List<CarbonEntry> get carbonEntries => List.unmodifiable(_carbon);

  double get totalCarbonKg =>
      _carbon.fold(0.0, (sum, e) => sum + e.kgCo2);

  double carbonThisWeekKg() {
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    return _carbon
        .where((e) => e.date.isAfter(weekAgo))
        .fold(0.0, (sum, e) => sum + e.kgCo2);
  }

  Map<String, double> carbonByCategory() {
    final map = <String, double>{};
    for (final e in _carbon) {
      map[e.category] = (map[e.category] ?? 0) + e.kgCo2;
    }
    return map;
  }

  void addCarbonEntry(CarbonEntry entry) {
    _carbon.insert(0, entry);
    _storage.writeList(_kCarbon, _carbon.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  void removeCarbonEntry(String id) {
    _carbon.removeWhere((e) => e.id == id);
    _storage.writeList(_kCarbon, _carbon.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  // ---- Waste -----------------------------------------------------------
  List<WasteEntry> get wasteEntries => List.unmodifiable(_waste);

  double wasteByStream(String stream) => _waste
      .where((e) => e.stream == stream)
      .fold(0.0, (sum, e) => sum + e.kg);

  double get totalWasteKg => _waste.fold(0.0, (sum, e) => sum + e.kg);

  double get diversionRate {
    final total = totalWasteKg;
    if (total == 0) return 0;
    final diverted = wasteByStream('Recycle') +
        wasteByStream('Compost') +
        wasteByStream('Reuse');
    return diverted / total;
  }

  void addWasteEntry(WasteEntry entry) {
    _waste.insert(0, entry);
    _storage.writeList(_kWaste, _waste.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  void removeWasteEntry(String id) {
    _waste.removeWhere((e) => e.id == id);
    _storage.writeList(_kWaste, _waste.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  // ---- Challenges ------------------------------------------------------
  ChallengeProgress? progressFor(String challengeId) =>
      _challengeProgress[challengeId];

  bool isJoined(String challengeId) =>
      _challengeProgress[challengeId]?.joined ?? false;

  int get joinedChallengeCount =>
      _challengeProgress.values.where((p) => p.joined).length;

  int get completedChallengeCount {
    var count = 0;
    for (final c in MockData.challenges) {
      final p = _challengeProgress[c.id];
      if (p != null && p.completedDays >= c.durationDays) count++;
    }
    return count;
  }

  void joinChallenge(String challengeId) {
    _challengeProgress[challengeId] =
        ChallengeProgress(challengeId: challengeId, joined: true);
    _persistChallenges();
    notifyListeners();
  }

  void leaveChallenge(String challengeId) {
    _challengeProgress.remove(challengeId);
    _persistChallenges();
    notifyListeners();
  }

  void logChallengeDay(Challenge challenge) {
    final p = _challengeProgress[challenge.id];
    if (p == null) return;
    if (p.completedDays < challenge.durationDays) {
      p.completedDays++;
      _persistChallenges();
      notifyListeners();
    }
  }

  void _persistChallenges() {
    _storage.writeList(
      _kChallenges,
      _challengeProgress.values.map((p) => p.toJson()).toList(),
    );
  }

  // ---- Forum -----------------------------------------------------------
  List<ForumPost> get forumPosts => List.unmodifiable(_forum);

  void addForumPost(ForumPost post) {
    _forum.insert(0, post);
    _persistForum();
    notifyListeners();
  }

  void likePost(String id) {
    final post = _forum.firstWhere((p) => p.id == id);
    post.likes++;
    _persistForum();
    notifyListeners();
  }

  void _persistForum() {
    _storage.writeList(_kForum, _forum.map((p) => p.toJson()).toList());
  }

  // ---- Recipe favorites ------------------------------------------------
  bool isFavoriteRecipe(String id) => _favoriteRecipes.contains(id);

  int get favoriteRecipeCount => _favoriteRecipes.length;

  void toggleFavoriteRecipe(String id) {
    if (!_favoriteRecipes.add(id)) {
      _favoriteRecipes.remove(id);
    }
    _storage.writeStringList(_kFavRecipes, _favoriteRecipes.toList());
    notifyListeners();
  }
}
