
import 'package:flutter/material.dart';

class LayoutScreen extends StatelessWidget {
  LayoutScreen({super.key});

  final List<String> posts = [
    'https://i.pinimg.com/736x/87/32/57/8732571b5825de5763cc8f72207bc374.jpg',
    'https://i.pinimg.com/736x/86/2e/24/862e24ae342244ed00c1321103745b45.jpg',
    'https://i.pinimg.com/736x/d6/f1/a3/d6f1a35d9f594643aa9e77655f47428c.jpg',
    'https://i.pinimg.com/736x/d7/07/a1/d707a17e518415828fbdbeb08b39d1a8.jpg',
    'https://i.pinimg.com/736x/44/77/ec/4477ec44599c89cd46efebae23bd2560.jpg',
    'https://i.pinimg.com/736x/13/be/f3/13bef33da4301a765979b6bdec8f3339.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Profile Banner with Gradient
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ const Color.fromARGB(255, 104, 1, 1), const Color.fromARGB(255, 59, 134, 247)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            children: [
        // 🔹 AppBar Row: Menu + Notification
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.menu, size: 35.0),
              color: Colors.white,
              onPressed: () {
                print('Menu button pressed');
              },
            ),
            const Text(
              'Layout Screen',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Stack(
              children: [
                IconButton(
                  color: Colors.white,
                  icon: const Icon(Icons.notifications, size: 35.0),
                  onPressed: () {
                    print('Notification button pressed');
                  },
                ),
                Positioned(
                  right: 8.0,
                  top: 8.0,
                  child: CircleAvatar(
                    radius: 10.0,
                    backgroundColor: Colors.red,
                    child: const Text(
                      '9',
                      style: TextStyle(color: Colors.white, fontSize: 12.0),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(),
                  // 🔹 Avatar + Name + Follow Button
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(
                          'https://i.pinimg.com/1200x/16/92/e8/1692e8ac395e7f4dfe45d3174af3a00a.jpg',
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Sukeerin Keerinnon",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Skywalker gang!!",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Follow"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Stats: Follow / Posts / Followers
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      ProfileStat(number: "150", label: "Follow"),
                      ProfileStat(number: "6", label: "Posts"),
                      ProfileStat(number: "8.06B", label: "Followers"),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // 🔹 Section Title: Photos
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Photos",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // 🔹 GridView of Posts
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.builder(
                  itemCount: posts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        posts[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 Widget: ProfileStat
class ProfileStat extends StatelessWidget {
  final String number;
  final String label;

  const ProfileStat({
    required this.number,
    required this.label,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.white70),
        ),
      ],
    );
  }
}