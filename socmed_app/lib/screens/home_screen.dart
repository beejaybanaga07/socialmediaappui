import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Helper widget to build the post header
  Widget _buildPostHeader({required String username, required String imageUrl}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 10),
          Text(
            username,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("InstaJay"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: [
          // 🔵 STORIES (Horizontal ScrollView)
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(
                6,
                    (index) => Padding(
                  padding: const EdgeInsets.all(8),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      "https://picsum.photos/200?seed=$index + 1}/200",
                    ),
                  ),
                ),
              ),
            ),
          ),

          const Divider(),

          // --- FIRST POST ---
          _buildPostHeader(
            username: "naruto_uzumaki",
            imageUrl: "https://tse3.mm.bing.net/th/id/OIP.Fktbi_2Lq0DOhmN0ISeFjwHaEJ?rs=1&pid=ImgDetMain&o=7&rm=3",
          ),
          Image.network(
            "https://tse3.mm.bing.net/th/id/OIP.Fktbi_2Lq0DOhmN0ISeFjwHaEJ?rs=1&pid=ImgDetMain&o=7&rm=3",
            fit: BoxFit.cover,
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.favorite_border),
                SizedBox(width: 15),
                Icon(Icons.comment_outlined),
                SizedBox(width: 15),
                Icon(Icons.send),
                Spacer(),
                Icon(Icons.bookmark_border),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "naruto_uzumaki: The Rivals.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          const SizedBox(height: 30),

          // --- SECOND POST ---
          _buildPostHeader(
            username: "sasuke_uchiha",
            imageUrl: "https://static2.srcdn.com/wordpress/wp-content/uploads/2019/01/naruto2-1.jpg",
          ),
          Image.network(
            "https://static2.srcdn.com/wordpress/wp-content/uploads/2019/01/naruto2-1.jpg",
            fit: BoxFit.cover,
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.favorite_border),
                SizedBox(width: 15),
                Icon(Icons.comment_outlined),
                SizedBox(width: 15),
                Icon(Icons.send),
                Spacer(),
                Icon(Icons.bookmark_border),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "sasuke_uchiha: On a mission.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
