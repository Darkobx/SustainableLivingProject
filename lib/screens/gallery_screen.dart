import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/gallery_image.dart';
import '../widgets/eco_image.dart';

/// Image Gallery — showcasing images on sustainable living, with category filter.
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _filter = 'All';

  List<String> get _categories =>
      ['All', ...{for (final g in MockData.gallery) g.category}];

  List<GalleryImage> get _images => _filter == 'All'
      ? MockData.gallery
      : MockData.gallery.where((g) => g.category == _filter).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Gallery')),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: _categories.map((c) {
                final selected = c == _filter;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: selected,
                    onSelected: (_) => setState(() => _filter = c),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: _images.length,
              itemBuilder: (_, i) {
                final image = _images[i];
                return GestureDetector(
                  onTap: () => _openViewer(context, image),
                  child: Hero(
                    tag: image.id,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          EcoImage(url: image.imageUrl, icon: Icons.image),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
                                ),
                              ),
                              child: Text(
                                image.title,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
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

  void _openViewer(BuildContext context, GalleryImage image) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(image.title),
        ),
        body: Center(
          child: Hero(
            tag: image.id,
            child: InteractiveViewer(
              child: EcoImage(url: image.imageUrl, fit: BoxFit.contain, icon: Icons.image),
            ),
          ),
        ),
      ),
    ));
  }
}
