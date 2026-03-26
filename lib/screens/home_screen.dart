import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/post_provider.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void showCreatePostDialog(BuildContext context) {
    String text = '';

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Create Post'),
        content: TextField(
          onChanged: (value) => text = value,
          decoration: const InputDecoration(
            hintText: 'What’s on your mind?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (text.isNotEmpty) {
                context.read<PostProvider>().addPost(text);
              }
              Navigator.pop(context);
            },
            child: const Text('Post'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<PostProvider>().posts;

    return Scaffold(
      appBar: AppBar(title: const Text('Meanoop')),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (_, index) {
          return PostCard(post: posts[index]);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showCreatePostDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}