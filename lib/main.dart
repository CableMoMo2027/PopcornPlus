// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/Home_screen/anime_home_screen_clean.dart';
// import 'package:ggez2/Screen/login2_screen.fixed.dart';
// import 'package:ggez2/Screen/login_screen.dart';
// import 'package:ggez2/splash_screen.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:ggez2/constant/app_constant.dart' as app_constants;
// import 'package:ggez2/intro_screen.dart';
// // import 'package:ggez2/Screen/Home_screen/anime_home_screen.dart';
// import 'package:ggez2/Screen/Profile_screen/profile_screen_new.dart';
// import 'package:ggez2/Screen/navbar_screen.dart';
// import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';
// import 'package:ggez2/Screen/signup_screen.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';
// import 'search_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';


// Future<void> main() async {

//   WidgetsFlutterBinding.ensureInitialized();
//   final uri = Uri.parse("https://api.themoviedb.org/3/search/movie?api_key=30c5774aca8c2552da7fb92503b85324&query=naruto&language=en-US",);
//     try {
//       final res = await http.get(uri).timeout(const Duration(seconds: 10));
//       if (res.statusCode == 200) {
//         print(res.body);
//       } else {
//         throw Exception('Status ${res.statusCode}');
//       }
//     } on TimeoutException catch (_) {
//       print("⏱️ Request timeout");
//     } catch (e) {
//       print("❌ Error: $e");
//     }


//   final prefs = await SharedPreferences.getInstance();
//   final hasSeenOnboarding = prefs.getBool(app_constants.kOnboardingKey) ?? false;
//   await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(MyApp(showIntro: !hasSeenOnboarding));
// }

// class MyApp extends StatelessWidget {
//   final bool showIntro;
//   const MyApp({super.key, required this.showIntro});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Galleria_App',
//       // home: const SplashScreen(),
//       home: GalleriaApp(tmdbService: TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324')),
//       // home:  showIntro ? const IntroScreen() :const AnimeHomeScreen(),
//       // home:  showIntro ? const LoginScreennn() : const GalleriaApp(),
//     );
//   }
// }



// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/Home_screen/anime_home_screen_clean.dart';
// import 'package:ggez2/Screen/login2_screen.fixed.dart';
// import 'package:ggez2/Screen/login_screen.dart';
// import 'package:ggez2/splash_screen.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:ggez2/constant/app_constant.dart' as app_constants;
// import 'package:ggez2/intro_screen.dart';
// // import 'package:ggez2/Screen/Home_screen/anime_home_screen.dart';
// import 'package:ggez2/Screen/Profile_screen/profile_screen_new.dart';
// import 'package:ggez2/Screen/navbar_screen.dart';
// import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';
// import 'package:ggez2/Screen/signup_screen.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';
// import 'search_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';
// import 'auth/auth_storage.dart';
// import 'splash_gate.dart';



// Future<void> main() async {

//   WidgetsFlutterBinding.ensureInitialized();
//   final uri = Uri.parse("https://api.themoviedb.org/3/search/movie?api_key=30c5774aca8c2552da7fb92503b85324&query=naruto&language=en-US",);
//     try {
//       final res = await http.get(uri).timeout(const Duration(seconds: 10));
//       if (res.statusCode == 200) {
//         print(res.body);
//       } else {
//         throw Exception('Status ${res.statusCode}');
//       }
//     } on TimeoutException catch (_) {
//       print("⏱️ Request timeout");
//     } catch (e) {
//       print("❌ Error: $e");
//     }


//   final prefs = await SharedPreferences.getInstance();
//   final hasSeenOnboarding = prefs.getBool(app_constants.kOnboardingKey) ?? false;
//   await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(MyApp(showIntro: !hasSeenOnboarding));
// }

// class MyApp extends StatelessWidget {
//   final bool showIntro;
//   const MyApp({super.key, required this.showIntro});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Galleria_App',
//       // home: const SplashScreen(),
//       home: GalleriaApp(tmdbService: TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324')),
//       // home:  showIntro ? const IntroScreen() :const AnimeHomeScreen(),
//       // home:  showIntro ? const LoginScreennn() : const GalleriaApp(),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ggez2/Screen/Home_screen/anime_home_screen_clean.dart';
import 'package:ggez2/Screen/login2_screen.fixed.dart';
import 'package:ggez2/Screen/login_screen.dart';
import 'package:ggez2/Screen/signup2_screen.dart';
import 'package:ggez2/splash_screen.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ggez2/constant/app_constant.dart' as app_constants;
import 'package:ggez2/intro_screen.dart';
import 'package:ggez2/Screen/Profile_screen/profile_screen_new.dart';
import 'package:ggez2/Screen/navbar_screen.dart';
import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';
import 'package:ggez2/Screen/signup_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'search_page.dart';
import 'package:ggez2/services/tmdb_service.dart';
import 'auth/auth_storage.dart';
import 'splash_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final uri = Uri.parse(
    "https://api.themoviedb.org/3/search/movie?api_key=30c5774aca8c2552da7fb92503b85324&query=naruto&language=en-US",
  );
  try {
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode == 200) {
      print(res.body);
    } else {
      throw Exception('Status ${res.statusCode}');
    }
  } on TimeoutException catch (_) {
    print("⏱️ Request timeout");
  } catch (e) {
    print("❌ Error: $e");
  }

  final prefs = await SharedPreferences.getInstance();
  final hasSeenOnboarding = prefs.getBool(app_constants.kOnboardingKey) ?? false;
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp(showIntro: !hasSeenOnboarding));
}

class MyApp extends StatelessWidget {
  final bool showIntro;
  const MyApp({super.key, required this.showIntro});

  @override
  Widget build(BuildContext context) {
    // สร้าง TmdbService instance เพื่อใช้ร่วมกัน
    final tmdbService = TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324');

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Galleria_App',
      
      // หน้าเริ่มต้น
      // home: GalleriaApp(tmdbService: tmdbService),
      home: SplashScreen(),
      
      // กำหนด Named Routes
      routes: {
        '/login': (context) => const LoginScreennn(), // หรือใช้ LoginScreen() ตามที่ต้องการ
        '/signup': (context) => const SignUpScreenn(),
        '/home': (context) => GalleriaApp(tmdbService: tmdbService),
        '/intro': (context) => const IntroScreen(),
        '/splash': (context) => const SplashScreen(),
        '/anime-home': (context) => const AnimeHomeScreen(),
        '/profile': (context) => ProfileScreen(tmdbService: tmdbService),
        '/navbar': (context) => NavbarScreen(),
        '/search': (context) => SearchPage(tmdbService: tmdbService),
      },
      
      // จัดการ route ที่ไม่มีการกำหนดไว้
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => const LoginScreennn(),
        );
      },
    );
  }
}