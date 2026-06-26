import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/certification.dart';
import '../widgets/common.dart';
import '../widgets/filter_bar.dart';

/// Module 4 — Green Certifications & Labels Guide.
class CertificationsScreen extends StatefulWidget {
  const CertificationsScreen({super.key});

  @override
  State<CertificationsScreen> createState() => _CertificationsScreenState();
}

class _CertificationsScreenState extends State<CertificationsScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Name (A–Z)';

  static const _sorts = ['Name (A–Z)', 'Category'];

  List<String> get _categories =>
      ['All', ...{for (final c in MockData.certifications) c.category}];

  List<Certification> get _results {
    var list = MockData.certifications.where((c) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          c.name.toLowerCase().contains(q) ||
          c.issuer.toLowerCase().contains(q) ||
          c.description.toLowerCase().contains(q);
      final matchesFilter = _filter == 'All' || c.category == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    if (_sort == 'Category') {
      list.sort((a, b) => a.category.compareTo(b.category));
    } else {
      list.sort((a, b) => a.name.compareTo(b.name));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Certifications & Labels')),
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
            searchHint: 'Search labels…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No labels match your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _CertCard(cert: results[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _CertCard extends StatelessWidget {
  const _CertCard({required this.cert});
  final Certification cert;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: CircleAvatar(
            backgroundColor: cert.color,
            child: const Icon(Icons.verified, color: Colors.white, size: 20),
          ),
          title: Text(cert.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('${cert.issuer} • ${cert.category}',
              style: const TextStyle(fontSize: 12.5)),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(cert.description, style: const TextStyle(fontSize: 13.5)),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cert.color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.search, size: 18, color: cert.color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(cert.whatToLookFor,
                        style: TextStyle(fontSize: 13, color: cert.color, fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
