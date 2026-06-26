import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../models/challenge.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/filter_bar.dart';

/// Module 3 — Sustainable Living Challenges.
class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Shortest first';

  static const _sorts = ['Shortest first', 'Longest first', 'Difficulty'];
  static const _difficultyOrder = {'Easy': 0, 'Medium': 1, 'Hard': 2};

  List<String> get _categories =>
      ['All', ...{for (final c in MockData.challenges) c.category}];

  List<Challenge> get _results {
    var list = MockData.challenges.where((c) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          c.title.toLowerCase().contains(q) ||
          c.description.toLowerCase().contains(q);
      final matchesFilter = _filter == 'All' || c.category == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    switch (_sort) {
      case 'Longest first':
        list.sort((a, b) => b.durationDays.compareTo(a.durationDays));
        break;
      case 'Difficulty':
        list.sort((a, b) =>
            _difficultyOrder[a.difficulty]!.compareTo(_difficultyOrder[b.difficulty]!));
        break;
      default:
        list.sort((a, b) => a.durationDays.compareTo(b.durationDays));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    context.watch<AppState>();
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Sustainable Challenges')),
      body: Column(
        children: [
          FilterBar(
            query: _query,
            onQuery: (v) => setState(() => _query = v),
            filterOptions: _categories,
            selectedFilter: _filter,
            onFilter: (v) => setState(() => _filter = v),
            sortOptions: _sorts,
            selectedSort: _sort,
            onSort: (v) => setState(() => _sort = v),
            filterLabel: 'Category',
            searchHint: 'Search challenges…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No challenges match your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _ChallengeCard(challenge: results[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard({required this.challenge});
  final Challenge challenge;

  Color get _difficultyColor {
    switch (challenge.difficulty) {
      case 'Easy':
        return AppColors.leaf;
      case 'Hard':
        return AppColors.danger;
      default:
        return AppColors.sun;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final progress = state.progressFor(challenge.id);
    final joined = progress?.joined ?? false;
    final done = progress?.completedDays ?? 0;
    final isComplete = done >= challenge.durationDays;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(challenge.title,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                ),
                TagChip(challenge.difficulty, color: _difficultyColor),
              ],
            ),
            const SizedBox(height: 6),
            Text(challenge.description,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
            const SizedBox(height: 10),
            Row(
              children: [
                TagChip(challenge.category, color: AppColors.water),
                const SizedBox(width: 8),
                Text('${challenge.durationDays} days',
                    style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600)),
              ],
            ),
            if (joined) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Progress: $done / ${challenge.durationDays} days',
                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                  if (isComplete)
                    const Row(children: [
                      Icon(Icons.verified, size: 16, color: AppColors.forest),
                      SizedBox(width: 4),
                      Text('Completed!',
                          style: TextStyle(color: AppColors.forest, fontWeight: FontWeight.w600, fontSize: 12.5)),
                    ]),
                ],
              ),
              const SizedBox(height: 6),
              LabeledProgress(value: done / challenge.durationDays),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isComplete
                          ? null
                          : () => context.read<AppState>().logChallengeDay(challenge),
                      icon: const Icon(Icons.check, size: 18),
                      label: const Text('Log a day'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () => context.read<AppState>().leaveChallenge(challenge.id),
                    child: const Text('Leave'),
                  ),
                ],
              ),
            ] else ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.read<AppState>().joinChallenge(challenge.id),
                  icon: const Icon(Icons.flag, size: 18),
                  label: const Text('Join challenge'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
