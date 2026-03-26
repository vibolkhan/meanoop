class Post {
  final String id;
  final String username;
  final String content;
  int likes;
  bool isLiked;

  Post({
    required this.id,
    required this.username,
    required this.content,
    this.likes = 0,
    this.isLiked = false,
  });
}