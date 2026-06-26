import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/eco_product.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/eco_image.dart';
import '../widgets/filter_bar.dart';

/// Module 2 — Eco-Friendly Product Suggestions (search, sort, filter).
class ProductSuggestionsScreen extends StatefulWidget {
  const ProductSuggestionsScreen({super.key});

  @override
  State<ProductSuggestionsScreen> createState() => _ProductSuggestionsScreenState();
}

class _ProductSuggestionsScreenState extends State<ProductSuggestionsScreen> {
  String _query = '';
  String _filter = 'All';
  String _sort = 'Top rated';

  static const _sorts = ['Top rated', 'Price: low to high', 'Price: high to low', 'Name (A–Z)'];

  List<String> get _categories =>
      ['All', ...{for (final p in MockData.products) p.category}];

  List<EcoProduct> get _results {
    var list = MockData.products.where((p) {
      final matchesQuery = _query.isEmpty ||
          p.name.toLowerCase().contains(_query.toLowerCase()) ||
          p.description.toLowerCase().contains(_query.toLowerCase()) ||
          p.ecoLabels.any((l) => l.toLowerCase().contains(_query.toLowerCase()));
      final matchesFilter = _filter == 'All' || p.category == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    switch (_sort) {
      case 'Price: low to high':
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: high to low':
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Name (A–Z)':
        list.sort((a, b) => a.name.compareTo(b.name));
        break;
      default:
        list.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(title: const Text('Eco-Friendly Products')),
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
            searchHint: 'Search products or labels…',
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(message: 'No products match your search.')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _ProductCard(product: results[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});
  final EcoProduct product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EcoImage(
              url: product.imageUrl,
              width: 92,
              height: 92,
              icon: Icons.shopping_bag,
              borderRadius: BorderRadius.circular(12),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 15, color: AppColors.sun),
                      const SizedBox(width: 2),
                      Text(product.rating.toString(),
                          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 10),
                      Text('\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 12.5, color: AppColors.forest, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(product.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: product.ecoLabels.map((l) => TagChip(l)).toList(),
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
