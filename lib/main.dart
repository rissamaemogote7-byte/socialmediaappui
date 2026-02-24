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
      home: InstagramUI(),
    );
  }
}

class InstagramUI extends StatelessWidget {
  const InstagramUI({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, String>> posts = [
      {
        "username": "Yssa_2",
        "profile": "https://i.pinimg.com/originals/92/cb/9a/92cb9a70dbeb5acc5ecbbf59252c8e4b",
        "image": "https://th.bing.com/th/id/R.621e17c54356c5aeda542df8c19527a0?rik=lR2urx0l7YNAmg&riu=http%3a%2f%2fwallpapercave.com%2fwp%2fJV0W3l4.jpg&ehk=7F%2fTPUVcgsPJtUP%2bPt0JSriQUckRdFswREOc8Bb9xmI%3d&risl=&pid=ImgRaw&r=0",
        "caption": "Enjoying the beautiful sunset 🌅"
      },

      {
        "username": "its_hyzel",
        "profile":
        "https://i.ibb.co/Qf4C05K/IMG-0221",
        "image":
        "https://feebo.in/cdn/shop/files/Feebo-cafe-interior-design-cost.webp?v=1732621825&width=3200",
        "caption": "Weekend vibes ✨"
      },

      {
        "username": "_AA",
        "profile":
        "https://i.ibb.co/Qf4C05K/IMG-0221",
        "image":
        "https://tse4.mm.bing.net/th/id/OIP.ULaAukU9DV2ZZt5iYXgPWQHaGV?rs=1&pid=ImgDetMain&o=7&rm=3",
        "caption": "It's been a while"
      }
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "InstaSite",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: const [
          Icon(Icons.favorite_border, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.send, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),
      body: ListView(
        children: [
          _buildStories(),
          const Divider(),
          ...posts.map((post) => _buildPost(post)).toList(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.video_library_outlined), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: ""),
        ],
      ),
    );
  }

  Widget _buildStories() {
    final List<String> usernames = [
      "You",
      "its_hyzel",
      "AA",
      "Sam",
      "Thalia",
      "Rouge",
      "Ali",
      "Sibal"

    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: usernames.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.purple,
                        Colors.orange,
                      ],
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=${index + 1}",
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  width: 70,
                  child: Text(
                    usernames[index],
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPost(Map<String, String> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile Row
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post["profile"]!),
          ),
          title: Text(
            post["username"]!,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          trailing: const Icon(Icons.more_vert),
        ),

        // Post Image
        Image.network(
          post["image"]!,
          fit: BoxFit.cover,
        ),

        // Action Buttons
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 5),
          child: Row(
            children: [
              Icon(Icons.favorite_border, size: 28),
              SizedBox(width: 15),
              Icon(Icons.mode_comment_outlined, size: 28),
              SizedBox(width: 15),
              Icon(Icons.send_outlined, size: 28),
              Spacer(),
              Icon(Icons.bookmark_border, size: 28),
            ],
          ),
        ),

        // Likes
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            "Liked by alex and 120 others",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        // Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: "${post["username"]!} ",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: post["caption"]!),
              ],
            ),
          ),
        ),

        const SizedBox(height: 15),
      ],
    );
  }
}