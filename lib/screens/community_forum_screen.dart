import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/forum_post.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/filter_bar.dart';

/// Module 9 — Community Forum & Support.
class CommunityForumScreen extends StatefulWidget {
  const CommunityForumScreen({super.key});

  @override
  State<CommunityForumScreen> createState() => _CommunityForumScreenState();
}

class _CommunityForumScreenState extends State<CommunityForumScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Newest';

  static const _categories = ['All', 'Tips', 'Wins', 'Questions', 'Challenges'];
  static const _sorts = ['Newest', 'Most liked'];

  List<ForumPost> _results(AppState state) {
    var list = state.forumPosts.where((p) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.body.toLowerCase().contains(q) ||
          p.author.toLowerCase().contains(q);
      final matchesFilter = _filter == 'All' || p.category == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    if (_sort == 'Most liked') {
      list.sort((a, b) => b.likes.compareTo(a.likes));
    } else {
      list.sort((a, b) => b.date.compareTo(a.date));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final results = _results(state);

    return Scaffold(
      appBar: AppBar(title: const Text('Community Forum')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openComposer(context),
        icon: const Icon(Icons.edit),
        label: const Text('New post'),
      ),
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
            filterLabel: 'Topic',
            searchHint: 'Search the community…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(
                    message: 'No posts yet.\nBe the first to share your journey!',
                    icon: Icons.forum_outlined,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _PostCard(post: results[i]),
                  ),
          ),
        ],
      ),
    );
  }

  void _openComposer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _ComposerSheet(),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post});
  final ForumPost post;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.forest,
                  radius: 18,
                  child: Text(post.author.isNotEmpty ? post.author[0].toUpperCase() : '?',
                      style: const TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(post.author, style: const TextStyle(fontWeight: FontWeight.w600)),
                          if (post.byMe) ...[
                            const SizedBox(width: 6),
                            const TagChip('You', color: AppColors.leaf),
                          ],
                        ],
                      ),
                      Text(DateFormat.yMMMd().format(post.date),
                          style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600)),
                    ],
                  ),
                ),
                TagChip(post.category, color: AppColors.water),
              ],
            ),
            const SizedBox(height: 12),
            Text(post.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5)),
            const SizedBox(height: 4),
            Text(post.body, style: TextStyle(fontSize: 13.5, color: Colors.grey.shade800)),
            const SizedBox(height: 10),
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => context.read<AppState>().likePost(post.id),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.favorite, size: 18, color: AppColors.danger),
                        const SizedBox(width: 6),
                        Text('${post.likes}', style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.support_agent, size: 18, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Text('Support', style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ComposerSheet extends StatefulWidget {
  const _ComposerSheet();

  @override
  State<_ComposerSheet> createState() => _ComposerSheetState();
}

class _ComposerSheetState extends State<_ComposerSheet> {
  final _nameController = TextEditingController();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  String _category = 'Tips';
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.paleGreen,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),
              Text('Share with the community', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Your name'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Topic'),
                items: const ['Tips', 'Wins', 'Questions', 'Challenges']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _bodyController,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Message', alignLabelWithHint: true),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: _post, child: const Text('Post')),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _post() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AppState>().addForumPost(ForumPost(
          id: 'fp${DateTime.now().microsecondsSinceEpoch}',
          author: _nameController.text.trim(),
          title: _titleController.text.trim(),
          body: _bodyController.text.trim(),
          category: _category,
          likes: 0,
          date: DateTime.now(),
          byMe: true,
        ));
    Navigator.pop(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Posted to the community')));
  }
}
