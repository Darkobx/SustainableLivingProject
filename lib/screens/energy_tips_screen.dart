import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/energy_tip.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/filter_bar.dart';

/// Module 7 — Energy Conservation Tips.
class EnergyTipsScreen extends StatefulWidget {
  const EnergyTipsScreen({super.key});

  @override
  State<EnergyTipsScreen> createState() => _EnergyTipsScreenState();
}

class _EnergyTipsScreenState extends State<EnergyTipsScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Highest impact';

  static const _sorts = ['Highest impact', 'Name (A–Z)'];
  static const _impactOrder = {'High': 0, 'Medium': 1, 'Low': 2};

  List<String> get _categories =>
      ['All', ...{for (final t in MockData.energyTips) t.category}];

  Color _impactColor(String impact) {
    switch (impact) {
      case 'High':
        return AppColors.forest;
      case 'Medium':
        return AppColors.sun;
      default:
        return AppColors.water;
    }
  }

  List<EnergyTip> get _results {
    var list = MockData.energyTips.where((t) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.description.toLowerCase().contains(q);
      final matchesFilter = _filter == 'All' || t.category == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    if (_sort == 'Name (A–Z)') {
      list.sort((a, b) => a.title.compareTo(b.title));
    } else {
      list.sort((a, b) => _impactOrder[a.impact]!.compareTo(_impactOrder[b.impact]!));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Energy Conservation Tips')),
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
            filterLabel: 'Area',
            searchHint: 'Search tips…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No tips match your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final tip = results[i];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                backgroundColor: _impactColor(tip.impact).withValues(alpha: 0.16),
                                child: Icon(Icons.bolt, color: _impactColor(tip.impact)),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(tip.title,
                                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                                    const SizedBox(height: 4),
                                    Text(tip.description,
                                        style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                                    const SizedBox(height: 10),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 6,
                                      children: [
                                        TagChip(tip.category, color: AppColors.water),
                                        TagChip('${tip.impact} impact', color: _impactColor(tip.impact)),
                                        TagChip(tip.estSaving, color: AppColors.forest),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
