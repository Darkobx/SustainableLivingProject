import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Reusable Search + Filter + Sort control used by every list screen.
/// Fulfils the general functional requirement for search, sort and filter.
class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
    required this.query,
    required this.onQuery,
    required this.filterOptions,
    required this.selectedFilter,
    required this.onFilter,
    required this.sortOptions,
    required this.selectedSort,
    required this.onSort,
    this.filterLabel = 'Filter',
    this.searchHint = 'Search…',
  });

  final String query;
  final ValueChanged<String> onQuery;
  final List<String> filterOptions;
  final String selectedFilter;
  final ValueChanged<String> onFilter;
  final List<String> sortOptions;
  final String selectedSort;
  final ValueChanged<String> onSort;
  final String filterLabel;
  final String searchHint;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        children: [
          TextField(
            onChanged: onQuery,
            decoration: InputDecoration(
              hintText: searchHint,
              prefixIcon: const Icon(Icons.search, color: AppColors.forest),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => onQuery(''),
                    ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _Dropdown(
                  icon: Icons.filter_list,
                  label: filterLabel,
                  value: selectedFilter,
                  options: filterOptions,
                  onChanged: onFilter,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Dropdown(
                  icon: Icons.sort,
                  label: 'Sort',
                  value: selectedSort,
                  options: sortOptions,
                  onChanged: onSort,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Dropdown extends StatelessWidget {
  const _Dropdown({
    required this.icon,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.mint),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.forest),
          const SizedBox(width: 6),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                isDense: true,
                borderRadius: BorderRadius.circular(12),
                style: const TextStyle(fontSize: 13.5, color: Colors.black87),
                items: options
                    .map((o) => DropdownMenuItem(value: o, child: Text(o, overflow: TextOverflow.ellipsis)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) onChanged(v);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
