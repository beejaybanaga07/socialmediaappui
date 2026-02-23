import 'package:flutter/material.dart';
import 'post_list.dart';


class PostList extends StatelessWidget {
  const PostList({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder for the post list
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            leading: const CircleAvatar(backgroundColor: Colors.blueGrey),
            title: Text('User ${index + 1}'),
            subtitle: const Text('This is a post.'),
          ),
        );
      },
    );
  }
}
