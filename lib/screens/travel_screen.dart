import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/travel_option.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/filter_bar.dart';

/// Module 8 — Eco-Travel Suggestions.
class TravelScreen extends StatefulWidget {
  const TravelScreen({super.key});

  @override
  State<TravelScreen> createState() => _TravelScreenState();
}

class _TravelScreenState extends State<TravelScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Lowest emissions';
  double _distance = 20;

  static const _sorts = ['Lowest emissions', 'Name (A–Z)'];

  List<String> get _modes =>
      ['All', ...{for (final t in MockData.travelOptions) t.mode}];

  IconData _iconFor(String mode) {
    switch (mode) {
      case 'Rail':
        return Icons.train;
      case 'Public Transit':
        return Icons.directions_bus;
      case 'Cycling':
        return Icons.directions_bike;
      case 'Walking':
        return Icons.directions_walk;
      case 'Carpool':
        return Icons.group;
      default:
        return Icons.hotel;
    }
  }

  List<TravelOption> get _results {
    var list = MockData.travelOptions.where((t) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.description.toLowerCase().contains(q);
      final matchesFilter = _filter == 'All' || t.mode == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    if (_sort == 'Name (A–Z)') {
      list.sort((a, b) => a.title.compareTo(b.title));
    } else {
      list.sort((a, b) => a.co2PerKm.compareTo(b.co2PerKm));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Eco-Travel Suggestions')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            color: AppColors.paleGreen,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Trip distance',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('${_distance.round()} km',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forest)),
                    ],
                  ),
                  Slider(
                    value: _distance,
                    min: 1,
                    max: 200,
                    divisions: 199,
                    activeColor: AppColors.forest,
                    label: '${_distance.round()} km',
                    onChanged: (v) => setState(() => _distance = v),
                  ),
                  const Text('See the estimated CO₂ for each option at this distance.',
                      style: TextStyle(fontSize: 12.5, color: Colors.black54)),
                ],
              ),
            ),
          ),
          FilterBar(
            query: _query,
            onQuery: (v) => setState(() => _query = v),
            filterOptions: _modes,
            selectedFilter: _filter,
            onFilter: (v) => setState(() => _filter = v),
            sortOptions: _sorts,
            selectedSort: _sort,
            onSort: (v) => setState(() => _sort = v),
            filterLabel: 'Mode',
            searchHint: 'Search travel options…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No options match your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final t = results[i];
                      final emissions = t.co2PerKm * _distance;
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: AppColors.mint,
                                child: Icon(_iconFor(t.mode), color: AppColors.forest),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(t.title,
                                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                                    const SizedBox(height: 4),
                                    Text(t.description,
                                        style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700)),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: t.tags.map((tag) => TagChip(tag, color: AppColors.leaf)).toList(),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                children: [
                                  Text(emissions == 0 ? '0' : emissions.toStringAsFixed(1),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: emissions == 0 ? AppColors.forest : Colors.black87)),
                                  const Text('kg CO₂', style: TextStyle(fontSize: 11, color: Colors.grey)),
                                ],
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
