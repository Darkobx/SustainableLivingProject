/// An educational article, video, or infographic on sustainability.
class EducationalContent {
  final String id;
  final String title;
  final String type; // Article, Video, Infographic
  final String topic; // Climate, Waste, Energy, Water, Biodiversity
  final String summary;
  final String body;
  final int readMinutes;
  final String imageUrl;

  const EducationalContent({
    required this.id,
    required this.title,
    required this.type,
    required this.topic,
    required this.summary,
    required this.body,
    required this.readMinutes,
    required this.imageUrl,
  });
}
