// import 'package:flutter/material.dart';
// import 'dart:ui';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: ScrollConfiguration(
//         behavior: const _NoGlowScrollBehavior(),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 // ===== Top section with blur background =====
//                 SizedBox(
//                   height: MediaQuery.of(context).size.height * 0.50,
//                   child: Stack(
//                     children: [
//                       Positioned.fill(
//                         child: Container(
//                           decoration: const BoxDecoration(
//                             image: DecorationImage(
//                               image: AssetImage('assets/images/pf.jpg'),
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           child: ClipRect(
//                             child: BackdropFilter(
//                               filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//                               child: Container(
//                                 color: const Color(0xFF1C1C1C).withOpacity(0.7),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               width: 120,
//                               height: 120,
//                               decoration: const BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 image: DecorationImage(
//                                   image: AssetImage('assets/images/pf.jpg'),
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 16),
//                             const Text(
//                               'Sukeerin Keerinnon',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 6),
//                             const Text(
//                               '@Sukeerin01',
//                               style: TextStyle(color: Colors.grey, fontSize: 16),
//                             ),
//                             const SizedBox(height: 16),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: const [
//                                 _Stat(number: '565', label: 'Watched'),
//                                 _Stat(number: '45', label: 'Achievement'),
//                                 _Stat(number: '80', label: 'Following'),
//                               ],
//                             ),
//                             const SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: const [
//                                 _Social(icon: Icons.camera_alt),
//                                 SizedBox(width: 20),
//                                 _Social(icon: Icons.telegram),
//                                 SizedBox(width: 20),
//                                 _Social(icon: Icons.facebook),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Container(color: const Color(0xFF121212), height: 1),

//                 // ===== Favorite Shows Section =====
//                 Container(
//                   color: const Color(0xFF121212),
//                   padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: const [
//                           Text(
//                             'Favorite Shows',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Text('See all →', style: TextStyle(color: Colors.grey, fontSize: 14)),
//                         ],
//                       ),
//                       const SizedBox(height: 12),

//       // ✅ คำนวณความสูงให้พอดี ไม่ล้น
//       SizedBox(
//         height: 375, // 180 + 15 + 180
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Column(
//             children: [
//               SizedBox(
//                 height: ShowCard.cardH,
//                 child: Row(children: _buildShowRow(0, 6)),
//               ),
//               const SizedBox(height: 15),
//               SizedBox(
//                 height: ShowCard.cardH,
//                 child: Row(children: _buildShowRow(6, 12)),
//               ),
//             ],
//           ),
//         ),
//       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------- cards ----------
//   List<Widget> _buildShowRow(int startIndex, int endIndex) {
//     final shows = [
//       {'title': 'Death Parade', 'image': 'https://upload.wikimedia.org/wikipedia/en/c/c3/Deathparadevisual.jpg'},
//       {'title': 'Clannad After Story', 'image': 'https://m.media-amazon.com/images/I/81R8HeREVwL.jpg'},
//       {'title': 'Demon Slayer', 'image': 'https://m.media-amazon.com/images/M/MV5BMWU1OGEwNmQtNGM3MS00YTYyLThmYmMtN2FjYzQzNzNmNTE0XkEyXkFqcGc@._V1_QL75_UX190_CR0,2,190,281_.jpg'},
//       {'title': 'Attack on Titan', 'image': 'https://cdn.readawrite.com/articles/10382/10381355/thumbnail/small.gif?1'},
//       {'title': 'One Piece', 'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlbBcaHEr5nDU4k9HJX86UdSVVKgz06IFw3Q&s'},
//       {'title': 'Naruto', 'image': 'https://m.media-amazon.com/images/M/MV5BZTNjOWI0ZTAtOGY1OS00ZGU0LWEyOWYtMjhkYjdlYmVjMDk2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg'},
//       {'title': 'My Hero Academia', 'image': 'https://upload.wikimedia.org/wikipedia/en/thumb/5/5a/Boku_no_Hero_Academia_Volume_1.png/250px-Boku_no_Hero_Academia_Volume_1.png'},
//       {'title': 'Jujutsu Kaisen', 'image': 'https://m.media-amazon.com/images/M/MV5BNmI1MmYxNWQtY2E5NC00ZTlmLWIzZGEtNzM1YmE3NDA5NzhjXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg'},
//       {'title': 'Tokyo Ghoul', 'image': 'https://m.media-amazon.com/images/M/MV5BZWI2NzZhMTItOTM3OS00NjcyLThmN2EtZGZjMjlhYWMwODMzXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg'},
//       {'title': 'Fullmetal Alchemist', 'image': 'https://f.ptcdn.info/362/041/000/o4tah511d1tiPupVAHvn-o.jpg'},
//       {'title': 'Hunter x Hunter', 'image': 'https://upload.wikimedia.org/wikipedia/en/8/82/Hunter_%C3%97_Hunter_%282011%29.png'},
//       {'title': 'One Punch Man', 'image': 'https://m.media-amazon.com/images/M/MV5BNzMwOGQ5MWItNzE3My00ZDYyLTk4NzAtZWIyYWI0NTZhYzY0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg'},
//     ];

//     final widgets = <Widget>[];
//     for (int i = startIndex; i < endIndex && i < shows.length; i++) {
//       final s = shows[i];
//       widgets.add(ShowCard(title: s['title']!, imageUrl: s['image']!));
//       if (i < endIndex - 1) widgets.add(const SizedBox(width: 12));
//     }
//     return widgets;
//   }
// }

// // ---------- small widgets ----------
// class _Stat extends StatelessWidget {
//   final String number;
//   final String label;
//   const _Stat({required this.number, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(number, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 4),
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
//       ],
//     );
//   }
// }

// class _Social extends StatelessWidget {
//   final IconData icon;
//   const _Social({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(8)),
//       child: Icon(icon, color: Colors.white, size: 20),
//     );
//   }
// }

// // ปิด glow overscroll (เมธอดใหม่)
// class _NoGlowScrollBehavior extends ScrollBehavior {
//   const _NoGlowScrollBehavior();
//   @override
//   Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
//     return child;
//   }
// }

// // ======= ShowCard: ขนาดเท่ากันทุกใบ =======
// class ShowCard extends StatelessWidget {
//   final String title;
//   final String imageUrl;
//   const ShowCard({super.key, required this.title, required this.imageUrl});

//   static const double cardW = 120;
//   static const double cardH = 180;
//   static const double labelH = 42;

//   @override
//   Widget build(BuildContext context) {
//     return ConstrainedBox(
//       constraints: const BoxConstraints.tightFor(width: cardW, height: cardH),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(12),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             Positioned.fill(
//               child: Image.network(
//                 imageUrl,
//                 fit: BoxFit.cover,
//                 loadingBuilder: (c, w, p) {
//                   if (p == null) return w;
//                   return Container(color: const Color(0xFF222222));
//                 },
//                 errorBuilder: (c, e, s) => Container(color: const Color(0xFF222222)),
//               ),
//             ),
//             Positioned(
//               left: 0,
//               right: 0,
//               bottom: 0,
//               height: labelH,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.black.withOpacity(0.0),
//                       Colors.black.withOpacity(0.75),
//                     ],
//                   ),
//                 ),
//                 alignment: Alignment.bottomLeft,
//                 child: Text(
//                   title,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }






// import 'package:flutter/material.dart';
// import 'package:ggez2/services/tmdb_service.dart';// เพิ่ม import
// import 'dart:ui';


// class ProfilePage extends StatefulWidget {
//   final TmdbService tmdbService; // รับ service ผ่าน constructor

//   const ProfilePage({
//     super.key,
//     required this.tmdbService,
//   });

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   List<Map<String, dynamic>> watchedShows = [];
//   bool isLoading = true;
//   String? errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _fetchWatchedShows();
//   }

//   // ฟังก์ชันดึงข้อมูลจาก TMDB API
//   Future<void> _fetchWatchedShows() async {
//     try {
//       setState(() {
//         isLoading = true;
//         errorMessage = null;
//       });

//       // ดึงหนังยอดนิยมจาก TMDB (ในอนาคตสามารถเปลี่ยนเป็น watchlist ของ user ได้)
//       final results = await widget.tmdbService.getPopularMovies(
//         language: 'en-US',
//         page: 1,
//       );

//       // แปลงข้อมูลให้อยู่ในรูปแบบที่ต้องการ
//       setState(() {
//         watchedShows = results.map((movie) {
//           return {
//             'id': movie['id'],
//             'title': movie['title'] ?? 'Unknown',
//             'image': widget.tmdbService.imageUrl(
//               movie['poster_path'],
//               size: 'w342',
//             ),
//             'rating': movie['vote_average']?.toString() ?? '0.0',
//             'release_date': movie['release_date'] ?? '',
//           };
//         }).toList();
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load movies';
//         isLoading = false;
//         // ใช้ข้อมูล mock เมื่อเกิด error
//         _loadMockData();
//       });
//       debugPrint('Error fetching shows: $e');
//     }
//   }

//   // ข้อมูล mock สำหรับทดสอบ (ใช้เมื่อ API มีปัญหา)
//   void _loadMockData() {
//     watchedShows = [
//       {'id': 1, 'title': 'Death Parade', 'image': 'https://upload.wikimedia.org/wikipedia/en/c/c3/Deathparadevisual.jpg', 'rating': '8.5'},
//       {'id': 2, 'title': 'Clannad After Story', 'image': 'https://m.media-amazon.com/images/I/81R8HeREVwL.jpg', 'rating': '9.0'},
//       {'id': 3, 'title': 'Demon Slayer', 'image': 'https://m.media-amazon.com/images/M/MV5BMWU1OGEwNmQtNGM3MS00YTYyLThmYmMtN2FjYzQzNzNmNTE0XkEyXkFqcGc@._V1_QL75_UX190_CR0,2,190,281_.jpg', 'rating': '8.7'},
//       {'id': 4, 'title': 'Attack on Titan', 'image': 'https://cdn.readawrite.com/articles/10382/10381355/thumbnail/small.gif?1', 'rating': '9.0'},
//       {'id': 5, 'title': 'One Piece', 'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlbBcaHEr5nDU4k9HJX86UdSVVKgz06IFw3Q&s', 'rating': '8.9'},
//       {'id': 6, 'title': 'Naruto', 'image': 'https://m.media-amazon.com/images/M/MV5BZTNjOWI0ZTAtOGY1OS00ZGU0LWEyOWYtMjhkYjdlYmVjMDk2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', 'rating': '8.4'},
//       {'id': 7, 'title': 'My Hero Academia', 'image': 'https://upload.wikimedia.org/wikipedia/en/thumb/5/5a/Boku_no_Hero_Academia_Volume_1.png/250px-Boku_no_Hero_Academia_Volume_1.png', 'rating': '8.3'},
//       {'id': 8, 'title': 'Jujutsu Kaisen', 'image': 'https://m.media-amazon.com/images/M/MV5BNmI1MmYxNWQtY2E5NC00ZTlmLWIzZGEtNzM1YmE3NDA5NzhjXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', 'rating': '8.6'},
//       {'id': 9, 'title': 'Tokyo Ghoul', 'image': 'https://m.media-amazon.com/images/M/MV5BZWI2NzZhMTItOTM3OS00NjcyLThmN2EtZGZjMjlhYWMwODMzXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', 'rating': '7.8'},
//       {'id': 10, 'title': 'Fullmetal Alchemist', 'image': 'https://f.ptcdn.info/362/041/000/o4tah511d1tiPupVAHvn-o.jpg', 'rating': '9.1'},
//       {'id': 11, 'title': 'Hunter x Hunter', 'image': 'https://upload.wikimedia.org/wikipedia/en/8/82/Hunter_%C3%97_Hunter_%282011%29.png', 'rating': '9.0'},
//       {'id': 12, 'title': 'One Punch Man', 'image': 'https://m.media-amazon.com/images/M/MV5BNzMwOGQ5MWItNzE3My00ZDYyLTk4NzAtZWIyYWI0NTZhYzY0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg', 'rating': '8.7'},
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: ScrollConfiguration(
//         behavior: const _NoGlowScrollBehavior(),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 // ===== Top section with blur background =====
//                 SizedBox(
//                   height: MediaQuery.of(context).size.height * 0.50,
//                   child: Stack(
//                     children: [
//                       Positioned.fill(
//                         child: Container(
//                           decoration: const BoxDecoration(
//                             image: DecorationImage(
//                               image: AssetImage('assets/images/pf.jpg'),
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           child: ClipRect(
//                             child: BackdropFilter(
//                               filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//                               child: Container(
//                                 color: const Color(0xFF1C1C1C).withOpacity(0.7),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               width: 120,
//                               height: 120,
//                               decoration: const BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 image: DecorationImage(
//                                   image: AssetImage('assets/images/pf.jpg'),
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 16),
//                             const Text(
//                               'Sukeerin Keerinnon',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 6),
//                             const Text(
//                               '@Sukeerin01',
//                               style: TextStyle(color: Colors.grey, fontSize: 16),
//                             ),
//                             const SizedBox(height: 16),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 _Stat(
//                                   number: watchedShows.length.toString(),
//                                   label: 'Watched',
//                                 ),
//                                 const _Stat(number: '45', label: 'Achievement'),
//                                 const _Stat(number: '80', label: 'Following'),
//                               ],
//                             ),
//                             const SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: const [
//                                 _Social(icon: Icons.camera_alt),
//                                 SizedBox(width: 20),
//                                 _Social(icon: Icons.telegram),
//                                 SizedBox(width: 20),
//                                 _Social(icon: Icons.facebook),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Container(color: const Color(0xFF121212), height: 1),

//                 // ===== Favorite Shows Section =====
//                 Container(
//                   color: const Color(0xFF121212),
//                   padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text(
//                             'Favorite Shows',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Row(
//                             children: [
//                               if (errorMessage != null)
//                                 const Padding(
//                                   padding: EdgeInsets.only(right: 8),
//                                   child: Icon(Icons.warning_amber, color: Colors.orange, size: 16),
//                                 ),
//                               GestureDetector(
//                                 onTap: _fetchWatchedShows,
//                                 child: Row(
//                                   children: const [
//                                     Icon(Icons.refresh, color: Colors.grey, size: 16),
//                                     SizedBox(width: 4),
//                                     Text(
//                                       'Refresh',
//                                       style: TextStyle(color: Colors.grey, fontSize: 14),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 12),

//                       // แสดง Loading, Error หรือข้อมูล
//                       if (isLoading)
//                         const SizedBox(
//                           height: 375,
//                           child: Center(
//                             child: CircularProgressIndicator(color: Colors.white),
//                           ),
//                         )
//                       else if (watchedShows.isEmpty)
//                         const SizedBox(
//                           height: 375,
//                           child: Center(
//                             child: Text(
//                               'No watched shows yet',
//                               style: TextStyle(color: Colors.grey, fontSize: 16),
//                             ),
//                           ),
//                         )
//                       else
//                         SizedBox(
//                           height: 375,
//                           child: SingleChildScrollView(
//                             scrollDirection: Axis.horizontal,
//                             child: Column(
//                               children: [
//                                 SizedBox(
//                                   height: ShowCard.cardH,
//                                   child: Row(children: _buildShowRow(0, 6)),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 SizedBox(
//                                   height: ShowCard.cardH,
//                                   child: Row(children: _buildShowRow(6, 12)),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------- cards ----------
//   List<Widget> _buildShowRow(int startIndex, int endIndex) {
//     final widgets = <Widget>[];
//     for (int i = startIndex; i < endIndex && i < watchedShows.length; i++) {
//       final show = watchedShows[i];
//       final title = show['title'] ?? 'Unknown';
//       final imageUrl = show['image'] ?? '';
//       final rating = show['rating'];
      
//       widgets.add(ShowCard(
//         title: title,
//         imageUrl: imageUrl,
//         rating: rating,
//       ));
//       if (i < endIndex - 1) widgets.add(const SizedBox(width: 12));
//     }
//     return widgets;
//   }
// }

// // ---------- small widgets ----------
// class _Stat extends StatelessWidget {
//   final String number;
//   final String label;
//   const _Stat({required this.number, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(number, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 4),
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
//       ],
//     );
//   }
// }

// class _Social extends StatelessWidget {
//   final IconData icon;
//   const _Social({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(8)),
//       child: Icon(icon, color: Colors.white, size: 20),
//     );
//   }
// }

// // ปิด glow overscroll
// class _NoGlowScrollBehavior extends ScrollBehavior {
//   const _NoGlowScrollBehavior();
//   @override
//   Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
//     return child;
//   }
// }

// // ======= ShowCard =======
// class ShowCard extends StatelessWidget {
//   final String title;
//   final String imageUrl;
//   final String? rating;
  
//   const ShowCard({
//     super.key,
//     required this.title,
//     required this.imageUrl,
//     this.rating,
//   });

//   static const double cardW = 120;
//   static const double cardH = 180;
//   static const double labelH = 42;

//   @override
//   Widget build(BuildContext context) {
//     return ConstrainedBox(
//       constraints: const BoxConstraints.tightFor(width: cardW, height: cardH),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(12),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             // รูปภาพ
//             Positioned.fill(
//               child: imageUrl.isNotEmpty
//                   ? Image.network(
//                       imageUrl,
//                       fit: BoxFit.cover,
//                       loadingBuilder: (c, w, p) {
//                         if (p == null) return w;
//                         return Container(
//                           color: const Color(0xFF222222),
//                           child: const Center(
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white54),
//                             ),
//                           ),
//                         );
//                       },
//                       errorBuilder: (c, e, s) => Container(
//                         color: const Color(0xFF222222),
//                         child: const Icon(Icons.broken_image, color: Colors.grey),
//                       ),
//                     )
//                   : Container(
//                       color: const Color(0xFF222222),
//                       child: const Icon(Icons.movie, color: Colors.grey, size: 40),
//                     ),
//             ),
            
//             // Rating badge (ถ้ามี)
//             if (rating != null)
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.7),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Icon(Icons.star, color: Colors.amber, size: 12),
//                       const SizedBox(width: 2),
//                       Text(
//                         double.tryParse(rating!)?.toStringAsFixed(1) ?? rating!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
            
//             // Title gradient
//             Positioned(
//               left: 0,
//               right: 0,
//               bottom: 0,
//               height: labelH,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.black.withOpacity(0.0),
//                       Colors.black.withOpacity(0.75),
//                     ],
//                   ),
//                 ),
//                 alignment: Alignment.bottomLeft,
//                 child: Text(
//                   title,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }









// import 'package:flutter/material.dart';
// import 'package:ggez2/services/tmdb_service.dart';// ปรับ path ตามโครงสร้างโปรเจคของคุณ
// import 'dart:ui';

// class ProfileScreen extends StatefulWidget {
//   final TmdbService tmdbService;
  
//   const ProfileScreen({
//     super.key,
//     required this.tmdbService,
//   });

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   List<Map<String, dynamic>> watchedShows = [];
//   bool isLoading = true;
//   String? errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _fetchWatchedShows();
//   }

//   /// ดึงข้อมูลหนังจาก TMDB API
//   Future<void> _fetchWatchedShows() async {
//     try {
//       setState(() {
//         isLoading = true;
//         errorMessage = null;
//       });

//       // ใช้ฟังก์ชันพิเศษสำหรับ Profile (จำกัด 12 เรื่อง)
//       final results = await widget.tmdbService.getFavoriteMoviesForProfile(
//         limit: 12,
//       );

//       // แปลงข้อมูลให้อยู่ในรูปแบบที่ใช้งาน
//       setState(() {
//         watchedShows = results.map((movie) {
//           return {
//             'id': movie['id'],
//             'title': movie['title'] ?? movie['name'] ?? 'Unknown',
//             'image': widget.tmdbService.imageUrl(
//               movie['poster_path'],
//               size: 'w342',
//             ),
//             'rating': movie['vote_average']?.toString() ?? '0.0',
//             'release_date': movie['release_date'] ?? '',
//           };
//         }).toList();
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load movies';
//         isLoading = false;
//       });
      
//       // แสดง error แต่ยังคงแสดง UI ได้
//       debugPrint('❌ Error fetching shows: $e');
      
//       // แสดง Snackbar เตือน
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Failed to load movies: $e'),
//             backgroundColor: Colors.red,
//             action: SnackBarAction(
//               label: 'Retry',
//               textColor: Colors.white,
//               onPressed: _fetchWatchedShows,
//             ),
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: ScrollConfiguration(
//         behavior: const _NoGlowScrollBehavior(),
//         child: SafeArea(
//           child: RefreshIndicator(
//             onRefresh: _fetchWatchedShows,
//             color: Colors.white,
//             backgroundColor: const Color(0xFF1C1C1C),
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // ===== Top section with blur background =====
//                   _buildProfileHeader(context),

//                   const Divider(
//                     color: Color(0xFF1C1C1C),
//                     height: 1,
//                     thickness: 1,
//                   ),

//                   // ===== Favorite Shows Section =====
//                   _buildFavoriteShowsSection(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// สร้างส่วน Header ของ Profile
//   Widget _buildProfileHeader(BuildContext context) {
//     return SizedBox(
//       height: MediaQuery.of(context).size.height * 0.50,
//       child: Stack(
//         children: [
//           // Background with blur
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage('assets/images/pf.jpg'),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               child: ClipRect(
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//                   child: Container(
//                     color: const Color(0xFF1C1C1C).withOpacity(0.7),
//                   ),
//                 ),
//               ),
//             ),
//           ),
          
//           // Profile content
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Profile image
//                 Container(
//                   width: 120,
//                   height: 120,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.3),
//                       width: 3,
//                     ),
//                     image: const DecorationImage(
//                       image: AssetImage('assets/images/pf.jpg'),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 // Name
//                 const Text(
//                   'Sukeerin Keerinnon',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
                
//                 // Username
//                 const Text(
//                   '@Sukeerin01',
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 16,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 // Stats
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _Stat(
//                       number: watchedShows.length.toString(),
//                       label: 'Watched',
//                     ),
//                     const _Stat(number: '45', label: 'Achievement'),
//                     const _Stat(number: '80', label: 'Following'),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
                
//                 // Social icons
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     _Social(icon: Icons.camera_alt),
//                     SizedBox(width: 20),
//                     _Social(icon: Icons.telegram),
//                     SizedBox(width: 20),
//                     _Social(icon: Icons.facebook),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// สร้างส่วน Favorite Shows
//   Widget _buildFavoriteShowsSection() {
//     return Container(
//       color: const Color(0xFF121212),
//       padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Favorite Shows',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
              
//               // Refresh button
//               GestureDetector(
//                 onTap: isLoading ? null : _fetchWatchedShows,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[800],
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         isLoading ? Icons.hourglass_empty : Icons.refresh,
//                         color: Colors.grey[300],
//                         size: 16,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         isLoading ? 'Loading...' : 'Refresh',
//                         style: TextStyle(
//                           color: Colors.grey[300],
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),

//           // Content
//           if (isLoading)
//             _buildLoadingState()
//           else if (errorMessage != null && watchedShows.isEmpty)
//             _buildErrorState()
//           else if (watchedShows.isEmpty)
//             _buildEmptyState()
//           else
//             _buildMoviesGrid(),
//         ],
//       ),
//     );
//   }

//   /// แสดงสถานะ Loading
//   Widget _buildLoadingState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             CircularProgressIndicator(
//               color: Colors.white,
//               strokeWidth: 3,
//             ),
//             SizedBox(height: 16),
//             Text(
//               'Loading movies...',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// แสดงสถานะ Error
//   Widget _buildErrorState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.error_outline,
//               color: Colors.red[300],
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'Failed to load movies',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               errorMessage ?? 'Unknown error',
//               style: const TextStyle(
//                 color: Colors.grey,
//                 fontSize: 14,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 24),
//             ElevatedButton.icon(
//               onPressed: _fetchWatchedShows,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Try Again'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.grey[800],
//                 foregroundColor: Colors.white,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// แสดงสถานะไม่มีข้อมูล
//   Widget _buildEmptyState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.movie_outlined,
//               color: Colors.grey[600],
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'No watched shows yet',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// แสดง Grid ของหนัง
//   Widget _buildMoviesGrid() {
//     return SizedBox(
//       height: 375,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Column(
//           children: [
//             // Row แรก (6 เรื่อง)
//             SizedBox(
//               height: ShowCard.cardH,
//               child: Row(
//                 children: _buildShowRow(0, 6),
//               ),
//             ),
//             const SizedBox(height: 15),
            
//             // Row ที่สอง (6 เรื่อง)
//             SizedBox(
//               height: ShowCard.cardH,
//               child: Row(
//                 children: _buildShowRow(6, 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// สร้างแถวของ ShowCard
//   List<Widget> _buildShowRow(int startIndex, int endIndex) {
//     final widgets = <Widget>[];
    
//     for (int i = startIndex; i < endIndex && i < watchedShows.length; i++) {
//       final show = watchedShows[i];
      
//       widgets.add(
//         ShowCard(
//           title: show['title'] ?? 'Unknown',
//           imageUrl: show['image'] ?? '',
//           rating: show['rating'],
//           onTap: () => _onMovieTap(show),
//         ),
//       );
      
//       if (i < endIndex - 1) {
//         widgets.add(const SizedBox(width: 12));
//       }
//     }
    
//     return widgets;
//   }

//   /// เมื่อคลิกที่หนัง
//   void _onMovieTap(Map<String, dynamic> movie) {
//     // TODO: Navigate to movie detail screen
//     debugPrint('Tapped on: ${movie['title']}');
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Selected: ${movie['title']}'),
//         duration: const Duration(seconds: 1),
//       ),
//     );
//   }
// }

// // ========== Small Widgets ==========

// class _Stat extends StatelessWidget {
//   final String number;
//   final String label;
  
//   const _Stat({
//     required this.number,
//     required this.label,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             color: Colors.grey,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _Social extends StatelessWidget {
//   final IconData icon;
  
//   const _Social({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(
//         color: Colors.grey[800],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Icon(icon, color: Colors.white, size: 20),
//     );
//   }
// }

// class _NoGlowScrollBehavior extends ScrollBehavior {
//   const _NoGlowScrollBehavior();
  
//   @override
//   Widget buildOverscrollIndicator(
//     BuildContext context,
//     Widget child,
//     ScrollableDetails details,
//   ) {
//     return child;
//   }
// }

// // ========== ShowCard ==========

// class ShowCard extends StatelessWidget {
//   final String title;
//   final String imageUrl;
//   final String? rating;
//   final VoidCallback? onTap;
  
//   const ShowCard({
//     super.key,
//     required this.title,
//     required this.imageUrl,
//     this.rating,
//     this.onTap,
//   });

//   static const double cardW = 120;
//   static const double cardH = 180;
//   static const double labelH = 42;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: ConstrainedBox(
//         constraints: const BoxConstraints.tightFor(
//           width: cardW,
//           height: cardH,
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(12),
//           child: Stack(
//             fit: StackFit.expand,
//             children: [
//               // รูปภาพ
//               _buildImage(),
              
//               // Rating badge
//               if (rating != null && rating!.isNotEmpty)
//                 _buildRatingBadge(),
              
//               // Title gradient
//               _buildTitleGradient(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImage() {
//     if (imageUrl.isEmpty) {
//       return Container(
//         color: const Color(0xFF222222),
//         child: const Icon(
//           Icons.movie,
//           color: Colors.grey,
//           size: 40,
//         ),
//       );
//     }

//     return Image.network(
//       imageUrl,
//       fit: BoxFit.cover,
//       loadingBuilder: (context, child, loadingProgress) {
//         if (loadingProgress == null) return child;
        
//         return Container(
//           color: const Color(0xFF222222),
//           child: Center(
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               value: loadingProgress.expectedTotalBytes != null
//                   ? loadingProgress.cumulativeBytesLoaded /
//                       loadingProgress.expectedTotalBytes!
//                   : null,
//               valueColor: const AlwaysStoppedAnimation<Color>(
//                 Colors.white54,
//               ),
//             ),
//           ),
//         );
//       },
//       errorBuilder: (context, error, stackTrace) {
//         return Container(
//           color: const Color(0xFF222222),
//           child: const Icon(
//             Icons.broken_image,
//             color: Colors.grey,
//             size: 40,
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildRatingBadge() {
//     final ratingValue = double.tryParse(rating!);
//     final displayRating = ratingValue?.toStringAsFixed(1) ?? rating!;

//     return Positioned(
//       top: 8,
//       right: 8,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//         decoration: BoxDecoration(
//           color: Colors.black.withOpacity(0.75),
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(
//             color: Colors.white.withOpacity(0.2),
//             width: 1,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(
//               Icons.star,
//               color: Colors.amber,
//               size: 12,
//             ),
//             const SizedBox(width: 3),
//             Text(
//               displayRating,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 11,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTitleGradient() {
//     return Positioned(
//       left: 0,
//       right: 0,
//       bottom: 0,
//       height: labelH,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Colors.black.withOpacity(0.0),
//               Colors.black.withOpacity(0.8),
//             ],
//           ),
//         ),
//         alignment: Alignment.bottomLeft,
//         child: Text(
//           title,
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 12,
//             fontWeight: FontWeight.w700,
//             height: 1.2,
//           ),
//         ),
//       ),
//     );
//   }
// }





// import 'package:flutter/material.dart';
// import 'package:ggez2/services/tmdb_service.dart';
// import 'dart:ui';

// class ProfileScreen extends StatefulWidget {
//   final TmdbService tmdbService;
  
//   const ProfileScreen({
//     super.key,
//     required this.tmdbService,
//   });

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   List<Map<String, dynamic>> watchedShows = [];
//   bool isLoading = true;
//   String? errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _fetchWatchedShows();
//   }

//   /// ดึงข้อมูลหนังที่เคยดูจาก TMDB API
//   Future<void> _fetchWatchedShows() async {
//     try {
//       setState(() {
//         isLoading = true;
//         errorMessage = null;
//       });

//       final results = await widget.tmdbService.getPopularMovies(
//         language: 'en-US',
//         page: 1,
//       );

//       final limitedResults = results.take(12).toList();

//       setState(() {
//         watchedShows = limitedResults.map((movie) {
//           final posterPath = movie['poster_path'];
//           return {
//             'id': movie['id'],
//             'title': movie['title'] ?? movie['name'] ?? 'Unknown',
//             'image': posterPath != null 
//                 ? widget.tmdbService.imageUrl(posterPath, size: 'w342')
//                 : '',
//             'rating': movie['vote_average']?.toString() ?? '0.0',
//             'release_date': movie['release_date'] ?? '',
//           };
//         }).toList();
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load movies';
//         isLoading = false;
//       });
      
//       debugPrint('❌ Error fetching shows: $e');
      
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Failed to load movies: $e'),
//             backgroundColor: Colors.red,
//             action: SnackBarAction(
//               label: 'Retry',
//               textColor: Colors.white,
//               onPressed: _fetchWatchedShows,
//             ),
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: ScrollConfiguration(
//         behavior: const _NoGlowScrollBehavior(),
//         child: SafeArea(
//           child: RefreshIndicator(
//             onRefresh: _fetchWatchedShows,
//             color: Colors.white,
//             backgroundColor: const Color(0xFF1C1C1C),
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   _buildProfileHeader(context),
//                   const Divider(
//                     color: Color(0xFF1C1C1C),
//                     height: 1,
//                     thickness: 1,
//                   ),
//                   _buildWatchedMoviesSection(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileHeader(BuildContext context) {
//     return SizedBox(
//       height: MediaQuery.of(context).size.height * 0.50,
//       child: Stack(
//         children: [
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage('assets/images/pf.jpg'),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               child: ClipRect(
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//                   child: Container(
//                     color: const Color(0xFF1C1C1C).withOpacity(0.7),
//                   ),
//                 ),
//               ),
//             ),
//           ),
          
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   width: 120,
//                   height: 120,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.3),
//                       width: 3,
//                     ),
//                     image: const DecorationImage(
//                       image: AssetImage('assets/images/pf.jpg'),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 const Text(
//                   'Sukeerin Keerinnon',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
                
//                 const Text(
//                   '@Sukeerin01',
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 16,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _Stat(
//                       number: watchedShows.length.toString(),
//                       label: 'Watched',
//                     ),
//                     const _Stat(number: '45', label: 'Achievement'),
//                     const _Stat(number: '80', label: 'Following'),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
                
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     _Social(icon: Icons.camera_alt),
//                     SizedBox(width: 20),
//                     _Social(icon: Icons.telegram),
//                     SizedBox(width: 20),
//                     _Social(icon: Icons.facebook),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildWatchedMoviesSection() {
//     return Container(
//       color: const Color(0xFF121212),
//       padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Watched Movies',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
              
//               GestureDetector(
//                 onTap: isLoading ? null : _fetchWatchedShows,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[800],
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         isLoading ? Icons.hourglass_empty : Icons.refresh,
//                         color: Colors.grey[300],
//                         size: 16,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         isLoading ? 'Loading...' : 'Refresh',
//                         style: TextStyle(
//                           color: Colors.grey[300],
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),

//           if (isLoading)
//             _buildLoadingState()
//           else if (errorMessage != null && watchedShows.isEmpty)
//             _buildErrorState()
//           else if (watchedShows.isEmpty)
//             _buildEmptyState()
//           else
//             _buildMoviesGrid(),
//         ],
//       ),
//     );
//   }

//   Widget _buildLoadingState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             CircularProgressIndicator(
//               color: Colors.white,
//               strokeWidth: 3,
//             ),
//             SizedBox(height: 16),
//             Text(
//               'Loading watched movies...',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildErrorState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.error_outline,
//               color: Colors.red[300],
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'Failed to load movies',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               errorMessage ?? 'Unknown error',
//               style: const TextStyle(
//                 color: Colors.grey,
//                 fontSize: 14,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 24),
//             ElevatedButton.icon(
//               onPressed: _fetchWatchedShows,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Try Again'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.grey[800],
//                 foregroundColor: Colors.white,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.movie_outlined,
//               color: Colors.grey[600],
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               "You haven't watched any movies yet",
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildMoviesGrid() {
//     return SizedBox(
//       height: 375,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Column(
//           children: [
//             SizedBox(
//               height: ShowCard.cardH,
//               child: Row(
//                 children: _buildShowRow(0, 6),
//               ),
//             ),
//             const SizedBox(height: 15),
            
//             SizedBox(
//               height: ShowCard.cardH,
//               child: Row(
//                 children: _buildShowRow(6, 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   List<Widget> _buildShowRow(int startIndex, int endIndex) {
//     final widgets = <Widget>[];
    
//     for (int i = startIndex; i < endIndex && i < watchedShows.length; i++) {
//       final show = watchedShows[i];
      
//       widgets.add(
//         ShowCard(
//           title: show['title'] ?? 'Unknown',
//           imageUrl: show['image'] ?? '',
//           rating: show['rating'],
//           onTap: () => _onMovieTap(show),
//         ),
//       );
      
//       if (i < endIndex - 1) {
//         widgets.add(const SizedBox(width: 12));
//       }
//     }
    
//     return widgets;
//   }

//   void _onMovieTap(Map<String, dynamic> movie) {
//     debugPrint('Tapped on: ${movie['title']}');
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Selected: ${movie['title']}'),
//         duration: const Duration(seconds: 1),
//       ),
//     );
//   }
// }

// // ========== Small Widgets ==========

// class _Stat extends StatelessWidget {
//   final String number;
//   final String label;
  
//   const _Stat({
//     required this.number,
//     required this.label,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             color: Colors.grey,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _Social extends StatelessWidget {
//   final IconData icon;
  
//   const _Social({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(
//         color: Colors.grey[800],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Icon(icon, color: Colors.white, size: 20),
//     );
//   }
// }

// class _NoGlowScrollBehavior extends ScrollBehavior {
//   const _NoGlowScrollBehavior();
  
//   @override
//   Widget buildOverscrollIndicator(
//     BuildContext context,
//     Widget child,
//     ScrollableDetails details,
//   ) {
//     return child;
//   }
// }

// // ========== ShowCard ==========

// class ShowCard extends StatelessWidget {
//   final String title;
//   final String imageUrl;
//   final String? rating;
//   final VoidCallback? onTap;
  
//   const ShowCard({
//     super.key,
//     required this.title,
//     required this.imageUrl,
//     this.rating,
//     this.onTap,
//   });

//   static const double cardW = 120;
//   static const double cardH = 180;
//   static const double labelH = 42;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: ConstrainedBox(
//         constraints: const BoxConstraints.tightFor(
//           width: cardW,
//           height: cardH,
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(12),
//           child: Stack(
//             fit: StackFit.expand,
//             children: [
//               _buildImage(),
              
//               if (rating != null && rating!.isNotEmpty)
//                 _buildRatingBadge(),
              
//               _buildTitleGradient(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImage() {
//     if (imageUrl.isEmpty) {
//       return Container(
//         color: const Color(0xFF222222),
//         child: const Icon(
//           Icons.movie,
//           color: Colors.grey,
//           size: 40,
//         ),
//       );
//     }

//     return Image.network(
//       imageUrl,
//       fit: BoxFit.cover,
//       loadingBuilder: (context, child, loadingProgress) {
//         if (loadingProgress == null) return child;
        
//         return Container(
//           color: const Color(0xFF222222),
//           child: Center(
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               value: loadingProgress.expectedTotalBytes != null
//                   ? loadingProgress.cumulativeBytesLoaded /
//                       loadingProgress.expectedTotalBytes!
//                   : null,
//               valueColor: const AlwaysStoppedAnimation<Color>(
//                 Colors.white54,
//               ),
//             ),
//           ),
//         );
//       },
//       errorBuilder: (context, error, stackTrace) {
//         return Container(
//           color: const Color(0xFF222222),
//           child: const Icon(
//             Icons.broken_image,
//             color: Colors.grey,
//             size: 40,
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildRatingBadge() {
//     final ratingValue = double.tryParse(rating!);
//     final displayRating = ratingValue?.toStringAsFixed(1) ?? rating!;

//     return Positioned(
//       top: 8,
//       right: 8,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//         decoration: BoxDecoration(
//           color: Colors.black.withOpacity(0.75),
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(
//             color: Colors.white.withOpacity(0.2),
//             width: 1,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(
//               Icons.star,
//               color: Colors.amber,
//               size: 12,
//             ),
//             const SizedBox(width: 3),
//             Text(
//               displayRating,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 11,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTitleGradient() {
//     return Positioned(
//       left: 0,
//       right: 0,
//       bottom: 0,
//       height: labelH,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Colors.black.withOpacity(0.0),
//               Colors.black.withOpacity(0.8),
//             ],
//           ),
//         ),
//         alignment: Alignment.bottomLeft,
//         child: Text(
//           title,
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 12,
//             fontWeight: FontWeight.w700,
//             height: 1.2,
//           ),
//         ),
//       ),
//     );
//   }
// }






// import 'package:flutter/material.dart';
// import 'package:ggez2/services/tmdb_service.dart';
// import 'dart:ui';

// import 'package:ggez2/setting_page.dart';

// class ProfileScreen extends StatefulWidget {
//   final TmdbService tmdbService;
  
//   const ProfileScreen({
//     super.key,
//     required this.tmdbService,
//   });

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   List<Map<String, dynamic>> watchedShows = [];
//   bool isLoading = true;
//   String? errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _fetchWatchedShows();
//   }

//   /// ดึงข้อมูลหนังที่เคยดูจาก TMDB API
//   Future<void> _fetchWatchedShows() async {
//     try {
//       setState(() {
//         isLoading = true;
//         errorMessage = null;
//       });

//       final results = await widget.tmdbService.getPopularMovies(
//         language: 'en-US',
//         page: 1,
//       );

//       final limitedResults = results.take(12).toList();

//       setState(() {
//         watchedShows = limitedResults.map((movie) {
//           final posterPath = movie['poster_path'];
//           return {
//             'id': movie['id'],
//             'title': movie['title'] ?? movie['name'] ?? 'Unknown',
//             'image': posterPath != null 
//                 ? widget.tmdbService.imageUrl(posterPath, size: 'w342')
//                 : '',
//             'rating': movie['vote_average']?.toString() ?? '0.0',
//             'release_date': movie['release_date'] ?? '',
//           };
//         }).toList();
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load movies';
//         isLoading = false;
//       });
      
//       debugPrint('❌ Error fetching shows: $e');
      
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Failed to load movies: $e'),
//             backgroundColor: Colors.red,
//             action: SnackBarAction(
//               label: 'Retry',
//               textColor: Colors.white,
//               onPressed: _fetchWatchedShows,
//             ),
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: ScrollConfiguration(
//         behavior: const _NoGlowScrollBehavior(),
//         child: SafeArea(
//           child: RefreshIndicator(
//             onRefresh: _fetchWatchedShows,
//             color: Colors.white,
//             backgroundColor: const Color(0xFF1C1C1C),
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   _buildProfileHeader(context),
//                   const Divider(
//                     color: Color(0xFF1C1C1C),
//                     height: 1,
//                     thickness: 1,
//                   ),
//                   _buildWatchedMoviesSection(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileHeader(BuildContext context) {
//     return SizedBox(
//       height: MediaQuery.of(context).size.height * 0.50,
//       child: Stack(
//         children: [
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage('assets/images/pf.jpg'),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               child: ClipRect(
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//                   child: Container(
//                     color: const Color(0xFF1C1C1C).withOpacity(0.7),
//                   ),
//                 ),
//               ),
//             ),
//           ),
          
//           // Settings Button
//           Positioned(
//             top: 16,
//             right: 16,
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 onTap: () => _navigateToSettings(context),
//                 borderRadius: BorderRadius.circular(12),
//                 child: Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.5),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.2),
//                       width: 1,
//                     ),
//                   ),
//                   child: const Icon(
//                     Icons.settings,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//           ),
          
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   width: 120,
//                   height: 120,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.3),
//                       width: 3,
//                     ),
//                     image: const DecorationImage(
//                       image: AssetImage('assets/images/pf.jpg'),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 const Text(
//                   'Sukeerin Keerinnon',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
                
//                 const Text(
//                   '@Sukeerin01',
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 16,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _Stat(
//                       number: watchedShows.length.toString(),
//                       label: 'Watched',
//                     ),
//                     const _Stat(number: '45', label: 'Achievement'),
//                     const _Stat(number: '80', label: 'Following'),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
                
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     _Social(icon: Icons.camera_alt),
//                     SizedBox(width: 20),
//                     _Social(icon: Icons.telegram),
//                     SizedBox(width: 20),
//                     _Social(icon: Icons.facebook),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildWatchedMoviesSection() {
//     return Container(
//       color: const Color(0xFF121212),
//       padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Watched Movies',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
              
//               GestureDetector(
//                 onTap: isLoading ? null : _fetchWatchedShows,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[800],
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         isLoading ? Icons.hourglass_empty : Icons.refresh,
//                         color: Colors.grey[300],
//                         size: 16,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         isLoading ? 'Loading...' : 'Refresh',
//                         style: TextStyle(
//                           color: Colors.grey[300],
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),

//           if (isLoading)
//             _buildLoadingState()
//           else if (errorMessage != null && watchedShows.isEmpty)
//             _buildErrorState()
//           else if (watchedShows.isEmpty)
//             _buildEmptyState()
//           else
//             _buildMoviesGrid(),
//         ],
//       ),
//     );
//   }

//   Widget _buildLoadingState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             CircularProgressIndicator(
//               color: Colors.white,
//               strokeWidth: 3,
//             ),
//             SizedBox(height: 16),
//             Text(
//               'Loading watched movies...',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildErrorState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.error_outline,
//               color: Colors.red[300],
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'Failed to load movies',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               errorMessage ?? 'Unknown error',
//               style: const TextStyle(
//                 color: Colors.grey,
//                 fontSize: 14,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 24),
//             ElevatedButton.icon(
//               onPressed: _fetchWatchedShows,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Try Again'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.grey[800],
//                 foregroundColor: Colors.white,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return SizedBox(
//       height: 375,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.movie_outlined,
//               color: Colors.grey[600],
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               "You haven't watched any movies yet",
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildMoviesGrid() {
//     return SizedBox(
//       height: 375,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Column(
//           children: [
//             SizedBox(
//               height: ShowCard.cardH,
//               child: Row(
//                 children: _buildShowRow(0, 6),
//               ),
//             ),
//             const SizedBox(height: 15),
            
//             SizedBox(
//               height: ShowCard.cardH,
//               child: Row(
//                 children: _buildShowRow(6, 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   List<Widget> _buildShowRow(int startIndex, int endIndex) {
//     final widgets = <Widget>[];
    
//     for (int i = startIndex; i < endIndex && i < watchedShows.length; i++) {
//       final show = watchedShows[i];
      
//       widgets.add(
//         ShowCard(
//           title: show['title'] ?? 'Unknown',
//           imageUrl: show['image'] ?? '',
//           rating: show['rating'],
//           onTap: () => _onMovieTap(show),
//         ),
//       );
      
//       if (i < endIndex - 1) {
//         widgets.add(const SizedBox(width: 12));
//       }
//     }
    
//     return widgets;
//   }

//   void _onMovieTap(Map<String, dynamic> movie) {
//     debugPrint('Tapped on: ${movie['title']}');
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Selected: ${movie['title']}'),
//         duration: const Duration(seconds: 1),
//       ),
//     );
//   }

//   /// Navigate to Settings Page
//   void _navigateToSettings(BuildContext context) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const SettingsPage(),
//       ),
//     );
//   }
// }

// // ========== Small Widgets ==========

// class _Stat extends StatelessWidget {
//   final String number;
//   final String label;
  
//   const _Stat({
//     required this.number,
//     required this.label,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             color: Colors.grey,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _Social extends StatelessWidget {
//   final IconData icon;
  
//   const _Social({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(
//         color: Colors.grey[800],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Icon(icon, color: Colors.white, size: 20),
//     );
//   }
// }

// class _NoGlowScrollBehavior extends ScrollBehavior {
//   const _NoGlowScrollBehavior();
  
//   @override
//   Widget buildOverscrollIndicator(
//     BuildContext context,
//     Widget child,
//     ScrollableDetails details,
//   ) {
//     return child;
//   }
// }

// // ========== ShowCard ==========

// class ShowCard extends StatelessWidget {
//   final String title;
//   final String imageUrl;
//   final String? rating;
//   final VoidCallback? onTap;
  
//   const ShowCard({
//     super.key,
//     required this.title,
//     required this.imageUrl,
//     this.rating,
//     this.onTap,
//   });

//   static const double cardW = 120;
//   static const double cardH = 180;
//   static const double labelH = 42;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: ConstrainedBox(
//         constraints: const BoxConstraints.tightFor(
//           width: cardW,
//           height: cardH,
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(12),
//           child: Stack(
//             fit: StackFit.expand,
//             children: [
//               _buildImage(),
              
//               if (rating != null && rating!.isNotEmpty)
//                 _buildRatingBadge(),
              
//               _buildTitleGradient(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImage() {
//     if (imageUrl.isEmpty) {
//       return Container(
//         color: const Color(0xFF222222),
//         child: const Icon(
//           Icons.movie,
//           color: Colors.grey,
//           size: 40,
//         ),
//       );
//     }

//     return Image.network(
//       imageUrl,
//       fit: BoxFit.cover,
//       loadingBuilder: (context, child, loadingProgress) {
//         if (loadingProgress == null) return child;
        
//         return Container(
//           color: const Color(0xFF222222),
//           child: Center(
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               value: loadingProgress.expectedTotalBytes != null
//                   ? loadingProgress.cumulativeBytesLoaded /
//                       loadingProgress.expectedTotalBytes!
//                   : null,
//               valueColor: const AlwaysStoppedAnimation<Color>(
//                 Colors.white54,
//               ),
//             ),
//           ),
//         );
//       },
//       errorBuilder: (context, error, stackTrace) {
//         return Container(
//           color: const Color(0xFF222222),
//           child: const Icon(
//             Icons.broken_image,
//             color: Colors.grey,
//             size: 40,
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildRatingBadge() {
//     final ratingValue = double.tryParse(rating!);
//     final displayRating = ratingValue?.toStringAsFixed(1) ?? rating!;

//     return Positioned(
//       top: 8,
//       right: 8,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//         decoration: BoxDecoration(
//           color: Colors.black.withOpacity(0.75),
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(
//             color: Colors.white.withOpacity(0.2),
//             width: 1,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(
//               Icons.star,
//               color: Colors.amber,
//               size: 12,
//             ),
//             const SizedBox(width: 3),
//             Text(
//               displayRating,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 11,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTitleGradient() {
//     return Positioned(
//       left: 0,
//       right: 0,
//       bottom: 0,
//       height: labelH,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Colors.black.withOpacity(0.0),
//               Colors.black.withOpacity(0.8),
//             ],
//           ),
//         ),
//         alignment: Alignment.bottomLeft,
//         child: Text(
//           title,
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 12,
//             fontWeight: FontWeight.w700,
//             height: 1.2,
//           ),
//         ),
//       ),
//     );
//   }
// }



















import 'package:flutter/material.dart';
import 'package:ggez2/services/tmdb_service.dart';
import 'package:ggez2/Screen/movie_detail_page.dart';
import 'dart:ui';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ggez2/setting_page.dart';

class ProfileScreen extends StatefulWidget {
  final TmdbService tmdbService;
  
  const ProfileScreen({
    super.key,
    required this.tmdbService,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<Map<String, dynamic>> favoriteMovies = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadFavoriteMovies();
  }

  /// โหลดหนังโปรดจาก SharedPreferences
  Future<void> _loadFavoriteMovies() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getStringList('favorite_movies') ?? [];
      
      final List<Map<String, dynamic>> loadedMovies = [];
      
      for (final jsonStr in favoritesJson) {
        final movie = jsonDecode(jsonStr) as Map<String, dynamic>;
        final posterPath = movie['poster_path'];
        
        loadedMovies.add({
          'id': movie['id'],
          'title': movie['title'] ?? 'Unknown',
          'image': posterPath != null 
              ? widget.tmdbService.imageUrl(posterPath, size: 'w342')
              : '',
          'rating': movie['vote_average']?.toString() ?? '0.0',
          'release_date': movie['release_date'] ?? '',
          'overview': movie['overview'] ?? '',
        });
      }

      setState(() {
        favoriteMovies = loadedMovies.reversed.toList(); // แสดงหนังใหม่ที่สุดก่อน
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load favorite movies';
        isLoading = false;
      });
      
      debugPrint('❌ Error loading favorites: $e');
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load favorites: $e'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: _loadFavoriteMovies,
            ),
          ),
        );
      }
    }
  }

  /// ลบหนังออกจาก Favorites
  Future<void> _removeFavorite(int movieId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getStringList('favorite_movies') ?? [];
      
      favoritesJson.removeWhere((json) {
        final movie = jsonDecode(json);
        return movie['id'] == movieId;
      });
      
      await prefs.setStringList('favorite_movies', favoritesJson);
      
      // Reload favorites
      await _loadFavoriteMovies();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Removed from favorites'),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      debugPrint('❌ Error removing favorite: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: ScrollConfiguration(
        behavior: const _NoGlowScrollBehavior(),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _loadFavoriteMovies,
            color: Colors.white,
            backgroundColor: const Color(0xFF1C1C1C),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildProfileHeader(context),
                  const Divider(
                    color: Color(0xFF1C1C1C),
                    height: 1,
                    thickness: 1,
                  ),
                  _buildFavoriteMoviesSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.50,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/pf.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    color: const Color(0xFF1C1C1C).withOpacity(0.7),
                  ),
                ),
              ),
            ),
          ),
          
          // Settings Button
          Positioned(
            top: 16,
            right: 16,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _navigateToSettings(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 3,
                    ),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/pf.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                const Text(
                  'Sukeerin Keerinnon',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                
                const Text(
                  '@Sukeerin01',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Stat(
                      number: favoriteMovies.length.toString(),
                      label: 'Favorites',
                    ),
                    const _Stat(number: '45', label: 'Achievement'),
                    const _Stat(number: '80', label: 'Following'),
                  ],
                ),
                const SizedBox(height: 20),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    _Social(icon: Icons.camera_alt),
                    SizedBox(width: 20),
                    _Social(icon: Icons.telegram),
                    SizedBox(width: 20),
                    _Social(icon: Icons.facebook),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteMoviesSection() {
    return Container(
      color: const Color(0xFF121212),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Favorite Movies',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              
              GestureDetector(
                onTap: isLoading ? null : _loadFavoriteMovies,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isLoading ? Icons.hourglass_empty : Icons.refresh,
                        color: Colors.grey[300],
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isLoading ? 'Loading...' : 'Refresh',
                        style: TextStyle(
                          color: Colors.grey[300],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (isLoading)
            _buildLoadingState()
          else if (errorMessage != null && favoriteMovies.isEmpty)
            _buildErrorState()
          else if (favoriteMovies.isEmpty)
            _buildEmptyState()
          else
            _buildMoviesGrid(),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return SizedBox(
      height: 375,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 3,
            ),
            SizedBox(height: 16),
            Text(
              'Loading favorite movies...',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return SizedBox(
      height: 375,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.red[300],
              size: 64,
            ),
            const SizedBox(height: 16),
            const Text(
              'Failed to load favorites',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage ?? 'Unknown error',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadFavoriteMovies,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return SizedBox(
      height: 375,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              color: Colors.grey[600],
              size: 64,
            ),
            const SizedBox(height: 16),
            const Text(
              "You haven't added any favorite movies yet",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "Tap the ❤️ icon on any movie to add it here",
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoviesGrid() {
    // คำนวณจำนวนแถว (6 หนังต่อแถว)
    final rowCount = (favoriteMovies.length / 6).ceil();
    final totalHeight = (ShowCard.cardH * rowCount) + (15 * (rowCount - 1));
    
    return SizedBox(
      height: totalHeight.toDouble(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          children: List.generate(rowCount, (rowIndex) {
            final startIndex = rowIndex * 6;
            final endIndex = (startIndex + 6).clamp(0, favoriteMovies.length);
            
            return Column(
              children: [
                if (rowIndex > 0) const SizedBox(height: 15),
                SizedBox(
                  height: ShowCard.cardH,
                  child: Row(
                    children: _buildShowRow(startIndex, endIndex),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  List<Widget> _buildShowRow(int startIndex, int endIndex) {
    final widgets = <Widget>[];
    
    for (int i = startIndex; i < endIndex && i < favoriteMovies.length; i++) {
      final movie = favoriteMovies[i];
      
      widgets.add(
        ShowCard(
          title: movie['title'] ?? 'Unknown',
          imageUrl: movie['image'] ?? '',
          rating: movie['rating'],
          onTap: () => _onMovieTap(movie),
          onLongPress: () => _showRemoveDialog(movie),
        ),
      );
      
      if (i < endIndex - 1) {
        widgets.add(const SizedBox(width: 12));
      }
    }
    
    return widgets;
  }

  void _onMovieTap(Map<String, dynamic> movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailPage(
          movieId: movie['id'],
          tmdb: widget.tmdbService,
          language: 'en-US',
        ),
      ),
    ).then((_) {
      // Refresh favorites when coming back
      _loadFavoriteMovies();
    });
  }

  void _showRemoveDialog(Map<String, dynamic> movie) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C1C1C),
          title: const Text(
            'Remove from Favorites?',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Do you want to remove "${movie['title']}" from your favorites?',
            style: const TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _removeFavorite(movie['id']);
              },
              child: const Text(
                'Remove',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Navigate to Settings Page
  void _navigateToSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SettingsPage(),
      ),
    );
  }
}

// ========== Small Widgets ==========

class _Stat extends StatelessWidget {
  final String number;
  final String label;
  
  const _Stat({
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _Social extends StatelessWidget {
  final IconData icon;
  
  const _Social({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}

class _NoGlowScrollBehavior extends ScrollBehavior {
  const _NoGlowScrollBehavior();
  
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}

// ========== ShowCard ==========

class ShowCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String? rating;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  
  const ShowCard({
    super.key,
    required this.title,
    required this.imageUrl,
    this.rating,
    this.onTap,
    this.onLongPress,
  });

  static const double cardW = 120;
  static const double cardH = 180;
  static const double labelH = 42;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: ConstrainedBox(
        constraints: const BoxConstraints.tightFor(
          width: cardW,
          height: cardH,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildImage(),
              
              if (rating != null && rating!.isNotEmpty)
                _buildRatingBadge(),
              
              _buildTitleGradient(),
              
              // Favorite Badge
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageUrl.isEmpty) {
      return Container(
        color: const Color(0xFF222222),
        child: const Icon(
          Icons.movie,
          color: Colors.grey,
          size: 40,
        ),
      );
    }

    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        
        return Container(
          color: const Color(0xFF222222),
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Colors.white54,
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: const Color(0xFF222222),
          child: const Icon(
            Icons.broken_image,
            color: Colors.grey,
            size: 40,
          ),
        );
      },
    );
  }

  Widget _buildRatingBadge() {
    final ratingValue = double.tryParse(rating!);
    final displayRating = ratingValue?.toStringAsFixed(1) ?? rating!;

    return Positioned(
      top: 8,
      right: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.75),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.star,
              color: Colors.amber,
              size: 12,
            ),
            const SizedBox(width: 3),
            Text(
              displayRating,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleGradient() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      height: labelH,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.0),
              Colors.black.withOpacity(0.8),
            ],
          ),
        ),
        alignment: Alignment.bottomLeft,
        child: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}