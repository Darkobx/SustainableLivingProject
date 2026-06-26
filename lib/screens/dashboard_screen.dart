import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// Module 10 — Sustainability Progress Dashboard.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final byCat = state.carbonByCategory();

    // A simple "eco score" derived from positive actions taken.
    final actions = state.carbonEntries.length +
        state.wasteEntries.length +
        state.joinedChallengeCount * 2 +
        state.completedChallengeCount * 3 +
        state.favoriteRecipeCount;
    final ecoScore = (actions * 4).clamp(0, 100);

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: AppColors.forest,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 72,
                          height: 72,
                          child: CircularProgressIndicator(
                            value: ecoScore / 100,
                            strokeWidth: 7,
                            backgroundColor: Colors.white24,
                            valueColor: const AlwaysStoppedAnimation(Colors.white),
                          ),
                        ),
                        Text('$ecoScore',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your Eco Score',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('Keep logging actions and joining challenges to grow your score.',
                            style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              StatCard(
                label: 'Carbon logged',
                value: '${state.totalCarbonKg.toStringAsFixed(0)} kg',
                icon: Icons.cloud_outlined,
              ),
              StatCard(
                label: 'This week',
                value: '${state.carbonThisWeekKg().toStringAsFixed(0)} kg',
                icon: Icons.calendar_today,
                color: AppColors.water,
              ),
              StatCard(
                label: 'Waste diverted',
                value: '${(state.diversionRate * 100).toStringAsFixed(0)}%',
                icon: Icons.recycling,
                color: AppColors.leaf,
              ),
              StatCard(
                label: 'Challenges joined',
                value: '${state.joinedChallengeCount}',
                icon: Icons.flag,
                color: AppColors.sun,
              ),
              StatCard(
                label: 'Challenges done',
                value: '${state.completedChallengeCount}',
                icon: Icons.verified,
                color: AppColors.forest,
              ),
              StatCard(
                label: 'Saved recipes',
                value: '${state.favoriteRecipeCount}',
                icon: Icons.favorite,
                color: AppColors.danger,
              ),
            ],
          ),
          if (byCat.isNotEmpty) ...[
            const SizedBox(height: 8),
            const SectionHeader('Carbon by category', icon: Icons.donut_small),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: byCat.entries.map((e) {
                    final fraction = state.totalCarbonKg == 0 ? 0.0 : e.value / state.totalCarbonKg;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(e.key, style: const TextStyle(fontWeight: FontWeight.w600)),
                              Text('${(fraction * 100).toStringAsFixed(0)}%'),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LabeledProgress(value: fraction),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          const SectionHeader('Active challenges', icon: Icons.flag_outlined),
          ...MockData.challenges.where((c) => state.isJoined(c.id)).map((c) {
            final p = state.progressFor(c.id)!;
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                title: Text(c.title),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: LabeledProgress(value: p.completedDays / c.durationDays),
                ),
                trailing: Text('${p.completedDays}/${c.durationDays}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            );
          }),
          if (state.joinedChallengeCount == 0)
            const Padding(
              padding: EdgeInsets.all(8),
              child: EmptyState(
                message: 'No active challenges yet.\nJoin one to see your progress here.',
                icon: Icons.flag_outlined,
              ),
            ),
        ],
      ),
    );
  }
}
