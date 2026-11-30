class Post {
  final String name;
final String date;
final String description;
final String? image;
final String? avatarImage;
final int likes;
final bool hasImage;

  const Post({
    required this.name,
    required this.date,
    required this.description,

this.image,
this.avatarImage,
required this.likes,
this.hasImage = false,
  });
}