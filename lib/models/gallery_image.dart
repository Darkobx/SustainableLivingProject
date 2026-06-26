/// An image shown in the sustainable-living photo gallery.
class GalleryImage {
  final String id;
  final String title;
  final String category; // Nature, Renewable, Recycling, Community, Lifestyle
  final String imageUrl;

  const GalleryImage({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
  });
}
