import 'package:flutter/material.dart';
import 'package:ggez2/Screen/Profile_screen/profile_screen_new.dart';
import 'package:ggez2/constant/app_constant.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ggez2/Screen/Home_screen/anime_home_screen.dart';
import 'package:ggez2/Screen/Home_screen/anime_home_screen_clean.dart';
import 'package:ggez2/notification.dart';
import 'package:ggez2/search_page.dart';
import 'package:ggez2/services/tmdb_service.dart';

// class GalleriaApp extends StatefulWidget {
//   const GalleriaApp({super.key});

//   @override
//   State<GalleriaApp> createState() => _GalleriaAppState();
// }

class GalleriaApp extends StatefulWidget {
  final TmdbService tmdbService; // ✅ เพิ่มบรรทัดนี้
  
  const GalleriaApp({
    super.key,
    required this.tmdbService, // ✅ เพิ่มบรรทัดนี้
  });

  @override
  State<GalleriaApp> createState() => _GalleriaAppState();
}

class _GalleriaAppState extends State<GalleriaApp> {

  int _pageIndex = 0; 
  List<Widget> get _pages => [
    AnimeHomeScreen(),
    SearchPage(tmdbService: widget.tmdbService),
    SmartNotificationPage(),
    ProfileScreen(tmdbService: widget.tmdbService), // ✅ ส่ง tmdbService ให้
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      body: _pages[_pageIndex],

      //Nav Bar
      bottomNavigationBar: CurvedNavigationBar(
        
        backgroundColor: const Color(0xFF121212),
        color: const Color.fromARGB(255, 0, 0, 0),
        animationDuration: Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, color: Color.fromARGB(255, 255, 255, 255), size: 30),
          Icon(Icons.search, color: Color.fromARGB(255, 255, 255, 255), size: 30),
          Icon(Icons.notifications, color: Color.fromARGB(255, 255, 255, 255), size: 30),
          Icon(Icons.person, color: Color.fromARGB(255, 255, 255, 255), size: 30),
        ],

        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
    );
  }
}

