import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../models/recipe.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/eco_image.dart';
import '../widgets/filter_bar.dart';

/// Module 6 — Sustainable Recipes & Meal Planning.
class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Quickest first';

  static const _sorts = ['Quickest first', 'Lowest carbon', 'Name (A–Z)'];

  List<String> get _filters => ['All', 'Favorites', 'Vegan', 'Vegetarian', 'Low-waste', 'Seasonal', 'Local'];

  List<Recipe> _results(AppState state) {
    var list = MockData.recipes.where((r) {
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          r.title.toLowerCase().contains(q) ||
          r.description.toLowerCase().contains(q) ||
          r.ingredients.any((i) => i.toLowerCase().contains(q));
      final matchesFilter = _filter == 'All' ||
          (_filter == 'Favorites' && state.isFavoriteRecipe(r.id)) ||
          r.tags.contains(_filter);
      return matchesQuery && matchesFilter;
    }).toList();

    switch (_sort) {
      case 'Lowest carbon':
        list.sort((a, b) => a.carbonScore.compareTo(b.carbonScore));
        break;
      case 'Name (A–Z)':
        list.sort((a, b) => a.title.compareTo(b.title));
        break;
      default:
        list.sort((a, b) => a.prepMinutes.compareTo(b.prepMinutes));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final results = _results(state);

    return Scaffold(
      appBar: AppBar(title: const Text('Sustainable Recipes')),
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
            filterLabel: 'Diet',
            searchHint: 'Search recipes or ingredients…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No recipes match your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _RecipeCard(recipe: results[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({required this.recipe});
  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final fav = state.isFavoriteRecipe(recipe.id);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                EcoImage(url: recipe.imageUrl, height: 150, width: double.infinity, icon: Icons.restaurant_menu),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(fav ? Icons.favorite : Icons.favorite_border,
                          color: fav ? AppColors.danger : Colors.grey),
                      onPressed: () => context.read<AppState>().toggleFavoriteRecipe(recipe.id),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(recipe.title,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined, size: 16, color: AppColors.forest),
                      const SizedBox(width: 4),
                      Text('${recipe.prepMinutes} min', style: const TextStyle(fontSize: 12.5)),
                      const SizedBox(width: 12),
                      const Icon(Icons.cloud_outlined, size: 16, color: AppColors.forest),
                      const SizedBox(width: 4),
                      Text('${recipe.carbonScore} carbon', style: const TextStyle(fontSize: 12.5)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: recipe.tags.map((t) => TagChip(t, color: AppColors.leaf)).toList(),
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

/// Recipe detail page with ingredients and method.
class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key, required this.recipe});
  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(recipe.title,
                  style: const TextStyle(fontSize: 15, shadows: [Shadow(blurRadius: 6)])),
              background: EcoImage(url: recipe.imageUrl, fit: BoxFit.cover, icon: Icons.restaurant_menu),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(recipe.description, style: const TextStyle(fontSize: 14.5)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      TagChip('${recipe.prepMinutes} min', color: AppColors.water),
                      TagChip('${recipe.carbonScore} carbon', color: AppColors.forest),
                      ...recipe.tags.map((t) => TagChip(t, color: AppColors.leaf)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Ingredients',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: AppColors.forest)),
                  const SizedBox(height: 8),
                  ...recipe.ingredients.map((i) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.check_circle_outline, size: 18, color: AppColors.leaf),
                            const SizedBox(width: 8),
                            Expanded(child: Text(i)),
                          ],
                        ),
                      )),
                  const SizedBox(height: 20),
                  const Text('Method',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: AppColors.forest)),
                  const SizedBox(height: 8),
                  ...recipe.steps.asMap().entries.map((e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: AppColors.forest,
                              child: Text('${e.key + 1}',
                                  style: const TextStyle(color: Colors.white, fontSize: 12)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(child: Text(e.value)),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
