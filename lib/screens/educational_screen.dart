import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/educational_content.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/eco_image.dart';
import '../widgets/filter_bar.dart';

/// Module 11 — Educational Content (articles, videos, infographics).
class EducationalScreen extends StatefulWidget {
  const EducationalScreen({super.key});

  @override
  State<EducationalScreen> createState() => _EducationalScreenState();
}

class _EducationalScreenState extends State<EducationalScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Shortest read';

  static const _sorts = ['Shortest read', 'Title (A–Z)'];

  List<String> get _filters {
    final topics = {for (final c in MockData.educational) c.topic};
    return ['All', 'Article', 'Video', 'Infographic', ...topics];
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'Video':
        return Icons.play_circle_outline;
      case 'Infographic':
        return Icons.insights;
      default:
        return Icons.article_outlined;
    }
  }

  List<EducationalContent> get _results {
    var list = MockData.educational.where((c) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          c.title.toLowerCase().contains(q) ||
          c.summary.toLowerCase().contains(q) ||
          c.topic.toLowerCase().contains(q);
      final matchesFilter =
          _filter == 'All' || c.type == _filter || c.topic == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    if (_sort == 'Title (A–Z)') {
      list.sort((a, b) => a.title.compareTo(b.title));
    } else {
      list.sort((a, b) => a.readMinutes.compareTo(b.readMinutes));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Educational Content')),
      body: Column(
        children: [
          FilterBar(
            query: _query,
            onQuery: (v) => setState(() => _query = v),
            filterOptions: _filters,
            selectedFilter: _filter,
            onFilter: (v) => setState(() => _filter = v),
            sortOptions: _sorts,
            selectedSort: _sort,
            onSort: (v) => setState(() => _sort = v),
            filterLabel: 'Type / topic',
            searchHint: 'Search articles…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No content matches your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final c = results[i];
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => _ArticleScreen(content: c)),
                          ),
                          child: Row(
                            children: [
                              EcoImage(url: c.imageUrl, width: 110, height: 110, icon: Icons.menu_book),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(_typeIcon(c.type), size: 15, color: AppColors.forest),
                                          const SizedBox(width: 4),
                                          Text(c.type,
                                              style: const TextStyle(
                                                  fontSize: 11.5,
                                                  color: AppColors.forest,
                                                  fontWeight: FontWeight.w600)),
                                          const Spacer(),
                                          Text('${c.readMinutes} min',
                                              style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600)),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(c.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                                      const SizedBox(height: 4),
                                      Text(c.summary,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                                    ],
                                  ),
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

class _ArticleScreen extends StatelessWidget {
  const _ArticleScreen({required this.content});
  final EducationalContent content;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: EcoImage(url: content.imageUrl, fit: BoxFit.cover, icon: Icons.menu_book),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    children: [
                      TagChip(content.type, color: AppColors.forest),
                      TagChip(content.topic, color: AppColors.water),
                      TagChip('${content.readMinutes} min read', color: AppColors.leaf),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(content.title,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.forest)),
                  const SizedBox(height: 8),
                  Text(content.summary,
                      style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.grey.shade700)),
                  const SizedBox(height: 16),
                  Text(content.body, style: const TextStyle(fontSize: 15, height: 1.5)),
                  if (content.type == 'Video') ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.mint.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.play_circle_fill, color: AppColors.forest, size: 32),
                          SizedBox(width: 12),
                          Expanded(child: Text('Video walkthrough available in the full version.')),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
