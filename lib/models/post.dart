class Post {
  final String name;
  final String date;
  final String description;
  final String? image;
  final int likes;
  final bool hasImage;

  const Post({
    required this.name,
    required this.date,
    required this.description,
    this.image,
    required this.likes,
    this.hasImage = false,
  });
}