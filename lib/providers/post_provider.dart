import 'package:flutter/material.dart';
import '../models/post.dart';

class PostProvider extends ChangeNotifier {
  final List<Post> _posts = [
    Post(id: '1', username: 'Vibol', content: 'Helldddddo Meanoop 🔥'),
    Post(id: '2', username: 'Dara', content: 'Nice app bro 😎'),
  ];

  List<Post> get posts => _posts;

  void addPost(String content) {
    _posts.insert(
      0,
      Post(
        id: DateTime.now().toString(),
        username: 'You',
        content: content,
      ),
    );
    notifyListeners();
  }

  void toggleLike(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);

    if (post.isLiked) {
      post.likes--;
      post.isLiked = false;
    } else {
      post.likes++;
      post.isLiked = true;
    }

    notifyListeners();
  }
}