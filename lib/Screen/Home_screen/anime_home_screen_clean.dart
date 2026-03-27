// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/movie_detail_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class AnimeHomeScreen extends StatefulWidget {
//   const AnimeHomeScreen({super.key});

//   @override
//   State<AnimeHomeScreen> createState() => _AnimeHomeScreenState();
// }

// class _AnimeHomeScreenState extends State<AnimeHomeScreen> {
//   // ✅ ใช้ TMDB Service
//   final TmdbService _tmdb = TmdbService(
//     apiKey: const String.fromEnvironment('TMDB_API_KEY', defaultValue: '30c5774aca8c2552da7fb92503b85324'),
//   );

//   // เดโม่ id สำหรับแบนเนอร์
//   static const int _demoMovieId = 1311031; // Demon Slayer: Infinity Castle

//   // สถานะลิสต์หนัง
//   bool _loading = true;
//   String _error = "";
//   List<dynamic> _popularMovies = []; // ✅ หนังยอดนิยม
//   List<dynamic> _upcomingMovies = []; // ✅ หนังที่กำลังจะเข้าฉาย

//   @override
//   void initState() {
//     super.initState();
//     _loadMovies();
//   }

//   Future<void> _loadMovies() async {
//     try {
//       // ✅ ดึงหนังยอดนิยม (Popular) สำหรับ Continue Watching
//       final popular = await _tmdb.getPopularMovies(language: 'en-US', page: 1);
      
//       // ✅ ดึงหนังที่กำลังจะเข้าฉาย (Upcoming) จริงๆ
//       final upcoming = await _tmdb.getUpcomingMovies(language: 'en-US', page: 1);
      
//       setState(() {
//         _popularMovies = popular;
//         _upcomingMovies = upcoming;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   void _openMovieDetails(int movieId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieDetailPage(
//           movieId: movieId,
//           tmdb: _tmdb,
//           language: 'en-US',
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: _loading
//             ? const Center(child: CircularProgressIndicator())
//             : _error.isNotEmpty
//                 ? _buildError()
//                 : SingleChildScrollView(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Top Navigation
//                         // Row(
//                         //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //   children: [
//                         //     Container(
//                         //       padding: const EdgeInsets.all(8),
//                         //       decoration: BoxDecoration(
//                         //         color: Colors.white,
//                         //         borderRadius: BorderRadius.circular(12),
//                         //       ),
//                         //       child: const Icon(Icons.menu, color: Colors.black),
//                         //     ),
//                         //     Container(
//                         //       padding: const EdgeInsets.all(8),
//                         //       decoration: BoxDecoration(
//                         //         color: const Color(0xFF2A2A2A),
//                         //         borderRadius: BorderRadius.circular(12),
//                         //       ),
//                         //       child: const Icon(Icons.notifications_outlined, color: Colors.white),
//                         //     ),
//                         //   ],
//                         // ),

//                         const SizedBox(height: 24),

//                         // Featured Banner
//                         InkWell(
//                           onTap: () => _openMovieDetails(_demoMovieId),
//                           borderRadius: BorderRadius.circular(20),
//                           child: Container(
//                             height: 320,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               image: const DecorationImage(
//                                 image: NetworkImage(
//                                   'https://images.immediate.co.uk/production/volatile/sites/3/2025/03/DSICDateAnnouncementKV2x3UK-1-Cropped-5bb23a9.png?resize=1366,910',
//                                 ),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 gradient: LinearGradient(
//                                   begin: Alignment.topCenter,
//                                   end: Alignment.bottomCenter,
//                                   colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
//                                 ),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Tag
//                                   Positioned(
//                                     top: 16,
//                                     left: 16,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: const Text(
//                                         'New',
//                                         style: TextStyle(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 18,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Text
//                                   Positioned(
//                                     bottom: 16,
//                                     left: 16,
//                                     right: 16,
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           'DEMON\nSLAYER',
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 32,
//                                             fontWeight: FontWeight.bold,
//                                             height: 0.9,
//                                           ),
//                                         ),
//                                         const SizedBox(height: 8),
//                                         Text(
//                                           'Demon Slayer Infinity Castle ›',
//                                           style: TextStyle(
//                                             color: Colors.white.withOpacity(0.8),
//                                             fontSize: 16,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 32),

//                         // ✅ Continue Watching Section (หนังยอดนิยม)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               'Popular Movies',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Text(
//                               'See all ${_popularMovies.length} ›',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.6),
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),

//                         // ✅ Popular Movies Horizontal List
//                         SizedBox(
//                           height: 200,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: (_popularMovies.length >= 10) ? 10 : _popularMovies.length,
//                             itemBuilder: (context, index) {
//                               final m = _popularMovies[index];
//                               final img = _tmdb.imageUrl(m['backdrop_path'] ?? m['poster_path'], size: 'w780');
//                               final title = (m['title'] ?? m['name'] ?? '-') as String;
//                               final rating = (m['vote_average'] ?? 0.0).toStringAsFixed(1);
//                               final id = m['id'] as int;

//                               return Container(
//                                 width: 160,
//                                 margin: const EdgeInsets.only(right: 16),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openMovieDetails(id),
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Container(
//                                         height: 120,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12),
//                                           image: img.isNotEmpty
//                                               ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
//                                               : null,
//                                           color: const Color(0xFF1A1A1A),
//                                         ),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(12),
//                                             gradient: LinearGradient(
//                                               begin: Alignment.topCenter,
//                                               end: Alignment.bottomCenter,
//                                               colors: [Colors.transparent, Colors.black.withOpacity(0.4)],
//                                             ),
//                                           ),
//                                           child: const Align(
//                                             alignment: Alignment.center,
//                                             child: Icon(Icons.play_circle_fill, color: Colors.white, size: 40),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 8),
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       children: [
//                                         const Icon(Icons.star, color: Colors.amber, size: 14),
//                                         const SizedBox(width: 4),
//                                         Text(
//                                           rating,
//                                           style: TextStyle(
//                                             color: Colors.white.withOpacity(0.8),
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 32),

//                         // ✅ Upcoming Section (หนังที่กำลังจะเข้าฉายใหม่)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               'Upcoming',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Text(
//                               'See all ›',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.6),
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),

//                         // ✅ Upcoming Movies Horizontal List
//                         SizedBox(
//                           height: 220,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: (_upcomingMovies.length >= 10) ? 10 : _upcomingMovies.length,
//                             itemBuilder: (context, index) {
//                               final m = _upcomingMovies[index];
//                               final img = _tmdb.imageUrl(m['poster_path'] ?? m['backdrop_path'], size: 'w500');
//                               final title = (m['title'] ?? m['name'] ?? '-') as String;
//                               final releaseDate = (m['release_date'] ?? '') as String;
//                               final id = m['id'] as int;

//                               return Container(
//                                 width: 130,
//                                 margin: const EdgeInsets.only(right: 12),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openMovieDetails(id),
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Container(
//                                         height: 180,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12),
//                                           image: img.isNotEmpty
//                                               ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
//                                               : null,
//                                           color: const Color(0xFF1A1A1A),
//                                         ),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(12),
//                                             gradient: LinearGradient(
//                                               begin: Alignment.topCenter,
//                                               end: Alignment.bottomCenter,
//                                               colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
//                                             ),
//                                           ),
//                                           child: releaseDate.isNotEmpty
//                                               ? Align(
//                                                   alignment: Alignment.topRight,
//                                                   child: Container(
//                                                     margin: const EdgeInsets.all(8),
//                                                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.red,
//                                                       borderRadius: BorderRadius.circular(6),
//                                                     ),
//                                                     child: Text(
//                                                       releaseDate.substring(0, releaseDate.length >= 7 ? 7 : releaseDate.length),
//                                                       style: const TextStyle(
//                                                         color: Colors.white,
//                                                         fontSize: 10,
//                                                         fontWeight: FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : null,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 2),
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//       ),
//     );
//   }

//   Widget _buildError() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(Icons.error_outline, size: 40, color: Colors.redAccent),
//             const SizedBox(height: 12),
//             Text(
//               'Failed to load movies.\n$_error',
//               style: const TextStyle(color: Colors.white),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 12),
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   _error = "";
//                   _loading = true;
//                 });
//                 _loadMovies();
//               },
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }








// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/movie_detail_page.dart'; 
// import 'package:ggez2/Screen/movie_list_screen.dart'; // ✅ Import หน้าใหม่
// import 'package:ggez2/services/tmdb_service.dart';

// class AnimeHomeScreen extends StatefulWidget {
//   const AnimeHomeScreen({super.key});

//   @override
//   State<AnimeHomeScreen> createState() => _AnimeHomeScreenState();
// }

// class _AnimeHomeScreenState extends State<AnimeHomeScreen> {
//   // ✅ ใช้ TMDB Service
//   final TmdbService _tmdb = TmdbService(
//     apiKey: const String.fromEnvironment('TMDB_API_KEY', defaultValue: '30c5774aca8c2552da7fb92503b85324'),
//   );

//   // เดโม่ id สำหรับแบนเนอร์
//   static const int _demoMovieId = 1311031; // Demon Slayer: Infinity Castle

//   // สถานะลิสต์หนัง
//   bool _loading = true;
//   String _error = "";
//   List<dynamic> _popularMovies = []; // ✅ หนังยอดนิยม
//   List<dynamic> _upcomingMovies = []; // ✅ หนังที่กำลังจะเข้าฉาย

//   @override
//   void initState() {
//     super.initState();
//     _loadMovies();
//   }

//   Future<void> _loadMovies() async {
//     try {
//       // ✅ ดึงหนังยอดนิยม (Popular) สำหรับ Continue Watching
//       final popular = await _tmdb.getPopularMovies(language: 'en-US', page: 1);
      
//       // ✅ ดึงหนังที่กำลังจะเข้าฉาย (Upcoming) จริงๆ
//       final upcoming = await _tmdb.getUpcomingMovies(language: 'en-US', page: 1);
      
//       setState(() {
//         _popularMovies = popular;
//         _upcomingMovies = upcoming;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   void _openMovieDetails(int movieId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieDetailPage(
//           movieId: movieId,
//           tmdb: _tmdb,
//           language: 'en-US',
//         ),
//       ),
//     );
//   }

//   // ✅ ฟังก์ชันเปิดหน้า Movie List
//   void _openMovieList(String title, String categoryType) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieListPage(
//           title: title,
//           categoryType: categoryType,
//           tmdb: _tmdb,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: _loading
//             ? const Center(child: CircularProgressIndicator())
//             : _error.isNotEmpty
//                 ? _buildError()
//                 : SingleChildScrollView(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 24),

//                         // Featured Banner
//                         InkWell(
//                           onTap: () => _openMovieDetails(_demoMovieId),
//                           borderRadius: BorderRadius.circular(20),
//                           child: Container(
//                             height: 320,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               image: const DecorationImage(
//                                 image: NetworkImage(
//                                   'https://images.immediate.co.uk/production/volatile/sites/3/2025/03/DSICDateAnnouncementKV2x3UK-1-Cropped-5bb23a9.png?resize=1366,910',
//                                 ),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 gradient: LinearGradient(
//                                   begin: Alignment.topCenter,
//                                   end: Alignment.bottomCenter,
//                                   colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
//                                 ),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Tag
//                                   Positioned(
//                                     top: 16,
//                                     left: 16,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: const Text(
//                                         'New',
//                                         style: TextStyle(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 18,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Text
//                                   Positioned(
//                                     bottom: 16,
//                                     left: 16,
//                                     right: 16,
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           'DEMON\nSLAYER',
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 32,
//                                             fontWeight: FontWeight.bold,
//                                             height: 0.9,
//                                           ),
//                                         ),
//                                         const SizedBox(height: 8),
//                                         Text(
//                                           'Demon Slayer Infinity Castle ›',
//                                           style: TextStyle(
//                                             color: Colors.white.withOpacity(0.8),
//                                             fontSize: 16,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 32),

//                         // ✅ Continue Watching Section (หนังยอดนิยม)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               'Popular Movies',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             InkWell(
//                               onTap: () => _openMovieList('Popular Movies', 'popular'), // ✅ เปิดหน้า list
//                               borderRadius: BorderRadius.circular(8),
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       'See all',
//                                       style: TextStyle(
//                                         color: Colors.white.withOpacity(0.6),
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Icon(
//                                       Icons.arrow_forward_ios,
//                                       size: 12,
//                                       color: Colors.white.withOpacity(0.6),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),

//                         // ✅ Popular Movies Horizontal List
//                         SizedBox(
//                           height: 200,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: (_popularMovies.length >= 10) ? 10 : _popularMovies.length,
//                             itemBuilder: (context, index) {
//                               final m = _popularMovies[index];
//                               final img = _tmdb.imageUrl(m['backdrop_path'] ?? m['poster_path'], size: 'w780');
//                               final title = (m['title'] ?? m['name'] ?? '-') as String;
//                               final rating = (m['vote_average'] ?? 0.0).toStringAsFixed(1);
//                               final id = m['id'] as int;

//                               return Container(
//                                 width: 160,
//                                 margin: const EdgeInsets.only(right: 16),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openMovieDetails(id),
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Container(
//                                         height: 120,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12),
//                                           image: img.isNotEmpty
//                                               ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
//                                               : null,
//                                           color: const Color(0xFF1A1A1A),
//                                         ),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(12),
//                                             gradient: LinearGradient(
//                                               begin: Alignment.topCenter,
//                                               end: Alignment.bottomCenter,
//                                               colors: [Colors.transparent, Colors.black.withOpacity(0.4)],
//                                             ),
//                                           ),
//                                           child: const Align(
//                                             alignment: Alignment.center,
//                                             child: Icon(Icons.play_circle_fill, color: Colors.white, size: 40),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 8),
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       children: [
//                                         const Icon(Icons.star, color: Colors.amber, size: 14),
//                                         const SizedBox(width: 4),
//                                         Text(
//                                           rating,
//                                           style: TextStyle(
//                                             color: Colors.white.withOpacity(0.8),
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 32),

//                         // ✅ Upcoming Section (หนังที่กำลังจะเข้าฉายใหม่)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               'Upcoming',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             InkWell(
//                               onTap: () => _openMovieList('Upcoming Movies', 'upcoming'), // ✅ เปิดหน้า list
//                               borderRadius: BorderRadius.circular(8),
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       'See all',
//                                       style: TextStyle(
//                                         color: Colors.white.withOpacity(0.6),
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Icon(
//                                       Icons.arrow_forward_ios,
//                                       size: 12,
//                                       color: Colors.white.withOpacity(0.6),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),

//                         // ✅ Upcoming Movies Horizontal List
//                         SizedBox(
//                           height: 220,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: (_upcomingMovies.length >= 10) ? 10 : _upcomingMovies.length,
//                             itemBuilder: (context, index) {
//                               final m = _upcomingMovies[index];
//                               final img = _tmdb.imageUrl(m['poster_path'] ?? m['backdrop_path'], size: 'w500');
//                               final title = (m['title'] ?? m['name'] ?? '-') as String;
//                               final releaseDate = (m['release_date'] ?? '') as String;
//                               final id = m['id'] as int;

//                               return Container(
//                                 width: 130,
//                                 margin: const EdgeInsets.only(right: 12),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openMovieDetails(id),
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Container(
//                                         height: 180,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12),
//                                           image: img.isNotEmpty
//                                               ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
//                                               : null,
//                                           color: const Color(0xFF1A1A1A),
//                                         ),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(12),
//                                             gradient: LinearGradient(
//                                               begin: Alignment.topCenter,
//                                               end: Alignment.bottomCenter,
//                                               colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
//                                             ),
//                                           ),
//                                           child: releaseDate.isNotEmpty
//                                               ? Align(
//                                                   alignment: Alignment.topRight,
//                                                   child: Container(
//                                                     margin: const EdgeInsets.all(8),
//                                                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.red,
//                                                       borderRadius: BorderRadius.circular(6),
//                                                     ),
//                                                     child: Text(
//                                                       releaseDate.substring(0, releaseDate.length >= 7 ? 7 : releaseDate.length),
//                                                       style: const TextStyle(
//                                                         color: Colors.white,
//                                                         fontSize: 10,
//                                                         fontWeight: FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : null,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 2),
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//       ),
//     );
//   }

//   Widget _buildError() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(Icons.error_outline, size: 40, color: Colors.redAccent),
//             const SizedBox(height: 12),
//             Text(
//               'Failed to load movies.\n$_error',
//               style: const TextStyle(color: Colors.white),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 12),
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   _error = "";
//                   _loading = true;
//                 });
//                 _loadMovies();
//               },
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/movie_detail_page.dart';
// import 'package:ggez2/Screen/movie_list_screen.dart'; // ✅ Import หน้าใหม่
// import 'package:ggez2/services/tmdb_service.dart';

// class AnimeHomeScreen extends StatefulWidget {
//   const AnimeHomeScreen({super.key});

//   @override
//   State<AnimeHomeScreen> createState() => _AnimeHomeScreenState();
// }

// class _AnimeHomeScreenState extends State<AnimeHomeScreen> {
//   // ✅ ใช้ TMDB Service
//   final TmdbService _tmdb = TmdbService(
//     apiKey: const String.fromEnvironment('TMDB_API_KEY', defaultValue: '30c5774aca8c2552da7fb92503b85324'),
//   );

//   // เดโม่ id สำหรับแบนเนอร์
//   static const int _demoMovieId = 1311031; // Demon Slayer: Infinity Castle

//   // สถานะลิสต์หนัง
//   bool _loading = true;
//   String _error = "";
//   List<dynamic> _popularMovies = []; // ✅ หนังยอดนิยม
//   List<dynamic> _upcomingMovies = []; // ✅ หนังที่กำลังจะเข้าฉาย

//   @override
//   void initState() {
//     super.initState();
//     _loadMovies();
//   }

//   Future<void> _loadMovies() async {
//     try {
//       // ✅ ดึงหนังยอดนิยม (Popular) สำหรับ Continue Watching
//       final popular = await _tmdb.getPopularMovies(language: 'en-US', page: 1);
      
//       // ✅ ดึงหนังที่กำลังจะเข้าฉาย (Upcoming) จริงๆ
//       final upcoming = await _tmdb.getUpcomingMovies(language: 'en-US', page: 1);
      
//       setState(() {
//         _popularMovies = popular;
//         _upcomingMovies = upcoming;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   void _openMovieDetails(int movieId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieDetailPage(
//           movieId: movieId,
//           tmdb: _tmdb,
//           language: 'en-US',
//         ),
//       ),
//     );
//   }

//   // ✅ ฟังก์ชันเปิดหน้า Movie List
//   void _openMovieList(String title, String categoryType) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieListPage(
//           title: title,
//           categoryType: categoryType,
//           tmdb: _tmdb,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: _loading
//             ? const Center(child: CircularProgressIndicator())
//             : _error.isNotEmpty
//                 ? _buildError()
//                 : SingleChildScrollView(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 24),

//                         // Featured Banner
//                         InkWell(
//                           onTap: () => _openMovieDetails(_demoMovieId),
//                           borderRadius: BorderRadius.circular(20),
//                           child: Container(
//                             height: 320,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               image: const DecorationImage(
//                                 image: NetworkImage(
//                                   'https://images.immediate.co.uk/production/volatile/sites/3/2025/03/DSICDateAnnouncementKV2x3UK-1-Cropped-5bb23a9.png?resize=1366,910',
//                                 ),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 gradient: LinearGradient(
//                                   begin: Alignment.topCenter,
//                                   end: Alignment.bottomCenter,
//                                   colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
//                                 ),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Tag
//                                   Positioned(
//                                     top: 16,
//                                     left: 16,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: const Text(
//                                         'New',
//                                         style: TextStyle(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 18,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Text
//                                   Positioned(
//                                     bottom: 16,
//                                     left: 16,
//                                     right: 16,
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           'DEMON\nSLAYER',
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 32,
//                                             fontWeight: FontWeight.bold,
//                                             height: 0.9,
//                                           ),
//                                         ),
//                                         const SizedBox(height: 8),
//                                         Text(
//                                           'Demon Slayer Infinity Castle ›',
//                                           style: TextStyle(
//                                             color: Colors.white.withOpacity(0.8),
//                                             fontSize: 16,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 32),

//                         // ✅ Continue Watching Section (หนังยอดนิยม)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               'Popular Movies',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             InkWell(
//                               onTap: () => _openMovieList('Popular Movies', 'popular'), // ✅ เปิดหน้า list
//                               borderRadius: BorderRadius.circular(8),
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       'See all',
//                                       style: TextStyle(
//                                         color: Colors.white.withOpacity(0.6),
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Icon(
//                                       Icons.arrow_forward_ios,
//                                       size: 12,
//                                       color: Colors.white.withOpacity(0.6),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),

//                         // ✅ Popular Movies Horizontal List
//                         SizedBox(
//                           height: 220,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: (_popularMovies.length >= 10) ? 10 : _popularMovies.length,
//                             itemBuilder: (context, index) {
//                               final m = _popularMovies[index];
//                               final img = _tmdb.imageUrl(m['poster_path'] ?? m['backdrop_path'], size: 'w500');
//                               final title = (m['title'] ?? m['name'] ?? '-') as String;
//                               final releaseDate = (m['release_date'] ?? '') as String;
//                               final id = m['id'] as int;

//                               return Container(
//                                 width: 130,
//                                 margin: const EdgeInsets.only(right: 12),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openMovieDetails(id),
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Container(
//                                         height: 180,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12),
//                                           image: img.isNotEmpty
//                                               ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
//                                               : null,
//                                           color: const Color(0xFF1A1A1A),
//                                         ),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(12),
//                                             gradient: LinearGradient(
//                                               begin: Alignment.topCenter,
//                                               end: Alignment.bottomCenter,
//                                               colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
//                                             ),
//                                           ),
//                                           child: releaseDate.isNotEmpty
//                                               ? Align(
//                                                   alignment: Alignment.topRight,
//                                                   child: Container(
//                                                     margin: const EdgeInsets.all(8),
//                                                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.red,
//                                                       borderRadius: BorderRadius.circular(6),
//                                                     ),
//                                                     child: Text(
//                                                       releaseDate.substring(0, releaseDate.length >= 7 ? 7 : releaseDate.length),
//                                                       style: const TextStyle(
//                                                         color: Colors.white,
//                                                         fontSize: 10,
//                                                         fontWeight: FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : null,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 2),
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 32),

//                         // ✅ Upcoming Section (หนังที่กำลังจะเข้าฉายใหม่)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               'Upcoming',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             InkWell(
//                               onTap: () => _openMovieList('Upcoming Movies', 'upcoming'), // ✅ เปิดหน้า list
//                               borderRadius: BorderRadius.circular(8),
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       'See all',
//                                       style: TextStyle(
//                                         color: Colors.white.withOpacity(0.6),
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Icon(
//                                       Icons.arrow_forward_ios,
//                                       size: 12,
//                                       color: Colors.white.withOpacity(0.6),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),

//                         // ✅ Upcoming Movies Horizontal List
//                         SizedBox(
//                           height: 220,
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: (_upcomingMovies.length >= 10) ? 10 : _upcomingMovies.length,
//                             itemBuilder: (context, index) {
//                               final m = _upcomingMovies[index];
//                               final img = _tmdb.imageUrl(m['poster_path'] ?? m['backdrop_path'], size: 'w500');
//                               final title = (m['title'] ?? m['name'] ?? '-') as String;
//                               final releaseDate = (m['release_date'] ?? '') as String;
//                               final id = m['id'] as int;

//                               return Container(
//                                 width: 130,
//                                 margin: const EdgeInsets.only(right: 12),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openMovieDetails(id),
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Container(
//                                         height: 180,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12),
//                                           image: img.isNotEmpty
//                                               ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
//                                               : null,
//                                           color: const Color(0xFF1A1A1A),
//                                         ),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(12),
//                                             gradient: LinearGradient(
//                                               begin: Alignment.topCenter,
//                                               end: Alignment.bottomCenter,
//                                               colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
//                                             ),
//                                           ),
//                                           child: releaseDate.isNotEmpty
//                                               ? Align(
//                                                   alignment: Alignment.topRight,
//                                                   child: Container(
//                                                     margin: const EdgeInsets.all(8),
//                                                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.red,
//                                                       borderRadius: BorderRadius.circular(6),
//                                                     ),
//                                                     child: Text(
//                                                       releaseDate.substring(0, releaseDate.length >= 7 ? 7 : releaseDate.length),
//                                                       style: const TextStyle(
//                                                         color: Colors.white,
//                                                         fontSize: 10,
//                                                         fontWeight: FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : null,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 2),
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ),

//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//       ),
//     );
//   }

//   Widget _buildError() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(Icons.error_outline, size: 40, color: Colors.redAccent),
//             const SizedBox(height: 12),
//             Text(
//               'Failed to load movies.\n$_error',
//               style: const TextStyle(color: Colors.white),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 12),
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   _error = "";
//                   _loading = true;
//                 });
//                 _loadMovies();
//               },
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }












import 'package:flutter/material.dart';
import 'package:ggez2/Screen/movie_detail_page.dart';
import 'package:ggez2/Screen/movie_list_screen.dart'; // ✅ Import หน้าใหม่
import 'package:ggez2/services/tmdb_service.dart';

class AnimeHomeScreen extends StatefulWidget {
  const AnimeHomeScreen({super.key});

  @override
  State<AnimeHomeScreen> createState() => _AnimeHomeScreenState();
}

class _AnimeHomeScreenState extends State<AnimeHomeScreen> {
  // ✅ ใช้ TMDB Service
  final TmdbService _tmdb = TmdbService(
    apiKey: const String.fromEnvironment('TMDB_API_KEY', defaultValue: '30c5774aca8c2552da7fb92503b85324'),
  );

  // เดโม่ id สำหรับแบนเนอร์
  static const int _demoMovieId = 1311031; // Demon Slayer: Infinity Castle

  // สถานะลิสต์หนัง
  bool _loading = true;
  String _error = "";
  List<dynamic> _popularMovies = []; // ✅ หนังยอดนิยม
  List<dynamic> _upcomingMovies = []; // ✅ หนังที่กำลังจะเข้าฉาย

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    try {
      // ✅ ดึงหนังยอดนิยม (Popular) สำหรับ Continue Watching
      final popular = await _tmdb.getPopularMovies(language: 'en-US', page: 1);
      
      // ✅ ดึงหนังที่กำลังจะเข้าฉาย (Upcoming) จริงๆ
      final upcoming = await _tmdb.getUpcomingMovies(language: 'en-US', page: 1);
      
      setState(() {
        _popularMovies = popular;
        _upcomingMovies = upcoming;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _openMovieDetails(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailPage(
          movieId: movieId,
          tmdb: _tmdb,
          language: 'en-US',
        ),
      ),
    );
  }

  // ✅ ฟังก์ชันเปิดหน้า Movie List
  void _openMovieList(String title, String categoryType) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieListPage(
          title: title,
          categoryType: categoryType,
          tmdb: _tmdb,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error.isNotEmpty
                ? _buildError()
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),

                        // Featured Banner
                        InkWell(
                          onTap: () => _openMovieDetails(_demoMovieId),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            height: 320,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: const DecorationImage(
                                image: NetworkImage(
                                  'https://images.immediate.co.uk/production/volatile/sites/3/2025/03/DSICDateAnnouncementKV2x3UK-1-Cropped-5bb23a9.png?resize=1366,910',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                                ),
                              ),
                              child: Stack(
                                children: [
                                  // Tag
                                  Positioned(
                                    top: 16,
                                    left: 16,
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        'New',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Text
                                  Positioned(
                                    bottom: 16,
                                    left: 16,
                                    right: 16,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'DEMON\nSLAYER',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 32,
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Demon Slayer Infinity Castle ›',
                                          style: TextStyle(
                                            color: Colors.white.withOpacity(0.8),
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // ✅ Continue Watching Section (หนังยอดนิยม)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Popular Movies',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            InkWell(
                              onTap: () => _openMovieList('Popular Movies', 'popular'), // ✅ เปิดหน้า list
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: Row(
                                  children: [
                                    Text(
                                      'See all',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.6),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 12,
                                      color: Colors.white.withOpacity(0.6),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // ✅ Popular Movies Horizontal List
                        SizedBox(
                          height: 230,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: (_popularMovies.length >= 10) ? 10 : _popularMovies.length,
                            itemBuilder: (context, index) {
                              final m = _popularMovies[index];
                              final img = _tmdb.imageUrl(m['poster_path'] ?? m['backdrop_path'], size: 'w500');
                              final title = (m['title'] ?? m['name'] ?? '-') as String;
                              final rating = (m['vote_average'] ?? 0.0).toStringAsFixed(1);
                              final id = m['id'] as int;

                              return Container(
                                width: 130,
                                margin: const EdgeInsets.only(right: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () => _openMovieDetails(id),
                                      borderRadius: BorderRadius.circular(12),
                                      child: Container(
                                        height: 180,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          image: img.isNotEmpty
                                              ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
                                              : null,
                                          color: const Color(0xFF1A1A1A),
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12),
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [Colors.transparent, Colors.black.withOpacity(0.4)],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, color: Colors.amber, size: 14),
                                        const SizedBox(width: 4),
                                        Text(
                                          rating,
                                          style: TextStyle(
                                            color: Colors.white.withOpacity(0.8),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 32),

                        // ✅ Upcoming Section (หนังที่กำลังจะเข้าฉายใหม่)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Upcoming',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            InkWell(
                              onTap: () => _openMovieList('Upcoming Movies', 'upcoming'), // ✅ เปิดหน้า list
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: Row(
                                  children: [
                                    Text(
                                      'See all',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.6),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 12,
                                      color: Colors.white.withOpacity(0.6),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // ✅ Upcoming Movies Horizontal List
                        SizedBox(
                          height: 220,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: (_upcomingMovies.length >= 10) ? 10 : _upcomingMovies.length,
                            itemBuilder: (context, index) {
                              final m = _upcomingMovies[index];
                              final img = _tmdb.imageUrl(m['poster_path'] ?? m['backdrop_path'], size: 'w500');
                              final title = (m['title'] ?? m['name'] ?? '-') as String;
                              final releaseDate = (m['release_date'] ?? '') as String;
                              final id = m['id'] as int;

                              return Container(
                                width: 130,
                                margin: const EdgeInsets.only(right: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () => _openMovieDetails(id),
                                      borderRadius: BorderRadius.circular(12),
                                      child: Container(
                                        height: 180,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          image: img.isNotEmpty
                                              ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
                                              : null,
                                          color: const Color(0xFF1A1A1A),
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12),
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                                            ),
                                          ),
                                          child: releaseDate.isNotEmpty
                                              ? Align(
                                                  alignment: Alignment.topRight,
                                                  child: Container(
                                                    margin: const EdgeInsets.all(8),
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.red,
                                                      borderRadius: BorderRadius.circular(6),
                                                    ),
                                                    child: Text(
                                                      releaseDate.substring(0, releaseDate.length >= 7 ? 7 : releaseDate.length),
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              : null,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 40, color: Colors.redAccent),
                                                const SizedBox(height: 8),
            Text(
              'Failed to load movies.\n$_error',
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                setState(() {
                  _error = "";
                  _loading = true;
                });
                _loadMovies();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}