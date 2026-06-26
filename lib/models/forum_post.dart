/// A community forum post where users share sustainability journeys.
class ForumPost {
  final String id;
  final String author;
  final String title;
  final String body;
  final String category; // Tips, Wins, Questions, Challenges
  int likes;
  final DateTime date;
  final bool byMe;

  ForumPost({
    required this.id,
    required this.author,
    required this.title,
    required this.body,
    required this.category,
    required this.likes,
    required this.date,
    this.byMe = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'author': author,
        'title': title,
        'body': body,
        'category': category,
        'likes': likes,
        'date': date.toIso8601String(),
        'byMe': byMe,
      };

  factory ForumPost.fromJson(Map<String, dynamic> json) => ForumPost(
        id: json['id'] as String,
        author: json['author'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
        category: json['category'] as String,
        likes: json['likes'] as int? ?? 0,
        date: DateTime.parse(json['date'] as String),
        byMe: json['byMe'] as bool? ?? false,
      );
}
