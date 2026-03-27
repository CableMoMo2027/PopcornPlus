// // import 'package:flutter/material.dart';
// // import 'package:cached_network_image/cached_network_image.dart';
// // import '../services/tmdb_service.dart';

// // class SearchPage extends StatefulWidget {
// //   const SearchPage({super.key});

// //   @override
// //   State<SearchPage> createState() => _SearchPageState();
// // }

// // class _SearchPageState extends State<SearchPage> {
// //   final _ctrl = TextEditingController();
// //   List<dynamic> _results = [];
// //   bool _loading = false;
// //   String _error = "";

// //   late TmdbService _tmdb;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _tmdb = TmdbService(apiKey: "30c5774aca8c2552da7fb92503b85324"); // ใส่ key จริงที่นี่
// //   }

// //   Future<void> _search() async {
// //     final q = _ctrl.text.trim();
// //     if (q.isEmpty) return;
// //     setState(() {
// //       _loading = true;
// //       _error = "";
// //     });
// //     try {
// //       final items = await _tmdb.searchMovies(q);
// //       setState(() => _results = items);
// //     } catch (e) {
// //       setState(() => _error = e.toString());
// //     } finally {
// //       setState(() => _loading = false);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("ค้นหาหนัง TMDb")),
// //       body: Column(
// //         children: [
// //           Padding(
// //             padding: const EdgeInsets.all(12),
// //             child: Row(
// //               children: [
// //                 Expanded(
// //                   child: TextField(
// //                     controller: _ctrl,
// //                     decoration: const InputDecoration(
// //                       hintText: "พิมพ์ชื่อหนัง...",
// //                       border: OutlineInputBorder(),
// //                     ),
// //                     onSubmitted: (_) => _search(),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 8),
// //                 ElevatedButton(
// //                   onPressed: _search,
// //                   child: const Text("ค้นหา"),
// //                 )
// //               ],
// //             ),
// //           ),
// //           if (_loading) const LinearProgressIndicator(),
// //           if (_error.isNotEmpty)
// //             Padding(
// //               padding: const EdgeInsets.all(12),
// //               child: Text("❌ $_error", style: const TextStyle(color: Colors.red)),
// //             ),
// //           Expanded(
// //             child: ListView.builder(
// //               itemCount: _results.length,
// //               itemBuilder: (context, i) {
// //                 final item = _results[i];
// //                 final poster = _tmdb.imageUrl(item['poster_path']);
// //                 return ListTile(
// //                   leading: poster.isNotEmpty
// //                       ? CachedNetworkImage(
// //                           imageUrl: poster,
// //                           width: 50,
// //                           fit: BoxFit.cover,
// //                         )
// //                       : const Icon(Icons.movie_outlined),
// //                   title: Text(item['title'] ?? "-"),
// //                   subtitle: Text(item['release_date'] ?? ""),
// //                 );
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../services/tmdb_service.dart';

// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   final _ctrl = TextEditingController();
//   List<dynamic> _results = [];
//   bool _loading = false;
//   String _error = "";

//   late TmdbService _tmdb;

//   @override
//   void initState() {
//     super.initState();
//     _tmdb = TmdbService(apiKey: "30c5774aca8c2552da7fb92503b85324");
//   }

//   Future<void> _search() async {
//     final q = _ctrl.text.trim();
//     if (q.isEmpty) return;
//     setState(() {
//       _loading = true;
//       _error = "";
//     });
//     try {
//       final items = await _tmdb.searchMovies(q);
//       setState(() => _results = items);
//     } catch (e) {
//       setState(() => _error = e.toString());
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Top Navigation
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.arrow_back, color: Colors.black),
//                   ),
//                   const Text(
//                     'ค้นหาหนัง',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.filter_list, color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),

//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2A2A2A),
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.1),
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: _ctrl,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           hintText: "พิมพ์ชื่อหนัง...",
//                           hintStyle: TextStyle(
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 16,
//                           ),
//                         ),
//                         onSubmitted: (_) => _search(),
//                       ),
//                     ),
//                     Container(
//                       margin: const EdgeInsets.only(right: 8),
//                       child: Material(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         child: InkWell(
//                           onTap: _search,
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             child: const Icon(
//                               Icons.search,
//                               color: Colors.black,
//                               size: 20,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Loading Indicator
//             if (_loading)
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 child: LinearProgressIndicator(
//                   backgroundColor: const Color(0xFF2A2A2A),
//                   valueColor: AlwaysStoppedAnimation<Color>(
//                     Colors.white.withOpacity(0.8),
//                   ),
//                 ),
//               ),

//             // Error Message
//             if (_error.isNotEmpty)
//               Container(
//                 margin: const EdgeInsets.all(16),
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     color: Colors.red.withOpacity(0.3),
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.error_outline,
//                       color: Colors.red.withOpacity(0.8),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(
//                         _error,
//                         style: TextStyle(
//                           color: Colors.red.withOpacity(0.8),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Section
//             if (_results.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'ผลการค้นหา (${_results.length})',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'ดูทั้งหมด ›',
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.6),
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Grid
//             Expanded(
//               child: _results.isEmpty && !_loading && _error.isEmpty
//                   ? _buildEmptyState()
//                   : Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: GridView.builder(
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           childAspectRatio: 0.6,
//                           crossAxisSpacing: 12,
//                           mainAxisSpacing: 12,
//                         ),
//                         itemCount: _results.length,
//                         itemBuilder: (context, i) {
//                           final item = _results[i];
//                           final poster = _tmdb.imageUrl(item['poster_path']);
//                           final title = item['title'] ?? "-";
//                           final releaseDate = item['release_date'] ?? "";
//                           final rating = item['vote_average']?.toDouble() ?? 0.0;

//                           return InkWell(
//                             onTap: () {
//                               // Handle movie tap
//                             },
//                             borderRadius: BorderRadius.circular(16),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(16),
//                                 color: const Color(0xFF2A2A2A),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   // Movie Poster
//                                   Expanded(
//                                     flex: 5,
//                                     child: Container(
//                                       width: double.infinity,
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         color: const Color(0xFF1A1A1A),
//                                       ),
//                                       child: ClipRRect(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         child: poster.isNotEmpty
//                                             ? Stack(
//                                                 children: [
//                                                   CachedNetworkImage(
//                                                     imageUrl: poster,
//                                                     width: double.infinity,
//                                                     height: double.infinity,
//                                                     fit: BoxFit.cover,
//                                                     placeholder: (context, url) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     errorWidget: (context, url, error) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   // Rating badge
//                                                   if (rating > 0)
//                                                     Positioned(
//                                                       top: 8,
//                                                       right: 8,
//                                                       child: Container(
//                                                         padding: const EdgeInsets.symmetric(
//                                                           horizontal: 8,
//                                                           vertical: 4,
//                                                         ),
//                                                         decoration: BoxDecoration(
//                                                           color: Colors.black.withOpacity(0.7),
//                                                           borderRadius: BorderRadius.circular(8),
//                                                         ),
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.min,
//                                                           children: [
//                                                             const Icon(
//                                                               Icons.star,
//                                                               color: Colors.amber,
//                                                               size: 12,
//                                                             ),
//                                                             const SizedBox(width: 2),
//                                                             Text(
//                                                               rating.toStringAsFixed(1),
//                                                               style: const TextStyle(
//                                                                 color: Colors.white,
//                                                                 fontSize: 10,
//                                                                 fontWeight: FontWeight.bold,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   // Play button overlay
//                                                   Container(
//                                                     decoration: BoxDecoration(
//                                                       gradient: LinearGradient(
//                                                         begin: Alignment.topCenter,
//                                                         end: Alignment.bottomCenter,
//                                                         colors: [
//                                                           Colors.transparent,
//                                                           Colors.black.withOpacity(0.3),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     child: const Center(
//                                                       child: Icon(
//                                                         Icons.play_circle_fill,
//                                                         color: Colors.white,
//                                                         size: 40,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               )
//                                             : Container(
//                                                 color: const Color(0xFF1A1A1A),
//                                                 child: Center(
//                                                   child: Icon(
//                                                     Icons.movie_outlined,
//                                                     color: Colors.white.withOpacity(0.3),
//                                                     size: 40,
//                                                   ),
//                                                 ),
//                                               ),
//                                       ),
//                                     ),
//                                   ),

//                                   // Movie Info
//                                   Expanded(
//                                     flex: 2,
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(12),
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             title,
//                                             style: const TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                             maxLines: 2,
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                           const SizedBox(height: 4),
//                                           if (releaseDate.isNotEmpty)
//                                             Text(
//                                               releaseDate.split('-')[0], // Show only year
//                                               style: TextStyle(
//                                                 color: Colors.white.withOpacity(0.6),
//                                                 fontSize: 12,
//                                               ),
//                                             ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: const Color(0xFF2A2A2A),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Icon(
//               Icons.search,
//               size: 60,
//               color: Colors.white.withOpacity(0.3),
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'ค้นหาหนังที่คุณชื่นชอบ',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'พิมพ์ชื่อหนังในช่องค้นหาเพื่อเริ่มต้น',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.6),
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }






// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../services/tmdb_service.dart';

// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   final _ctrl = TextEditingController();
//   List<dynamic> _results = [];
//   bool _loading = false;
//   String _error = "";

//   late TmdbService _tmdb;

//   @override
//   void initState() {
//     super.initState();
//     _tmdb = TmdbService(apiKey: "30c5774aca8c2552da7fb92503b85324");
//   }

//   Future<void> _search() async {
//     final q = _ctrl.text.trim();
//     if (q.isEmpty) return;
//     setState(() {
//       _loading = true;
//       _error = "";
//     });
//     try {
//       final items = await _tmdb.searchMovies(q);
//       setState(() => _results = items);
//     } catch (e) {
//       setState(() => _error = e.toString());
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   // แสดงรายละเอียดหนังใน Bottom Sheet
//   void _showMovieDetails(BuildContext context, Map<String, dynamic> movie) {
//     final poster = _tmdb.imageUrl(movie['poster_path']);
//     final title = movie['title'] ?? "ไม่มีชื่อ";
//     final overview = movie['overview'] ?? "ไม่มีรายละเอียด";
//     final releaseDate = movie['release_date'] ?? "";
//     final rating = movie['vote_average']?.toDouble() ?? 0.0;
//     final popularity = movie['popularity']?.toDouble() ?? 0.0;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       useSafeArea: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return Container(
//           decoration: const BoxDecoration(
//             color: Color(0xFF121212),
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Handle bar
//                   Center(
//                     child: Container(
//                       margin: const EdgeInsets.only(top: 12, bottom: 20),
//                       width: 40,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.3),
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ),
                  
//                   // Movie Header
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Movie Poster
//                       Container(
//                         width: 120,
//                         height: 180,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           color: const Color(0xFF2A2A2A),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: poster.isNotEmpty
//                               ? CachedNetworkImage(
//                                   imageUrl: poster,
//                                   fit: BoxFit.cover,
//                                   placeholder: (context, url) => Container(
//                                     color: const Color(0xFF2A2A2A),
//                                     child: Center(
//                                       child: Icon(
//                                         Icons.movie_outlined,
//                                         color: Colors.white.withOpacity(0.3),
//                                         size: 40,
//                                       ),
//                                     ),
//                                   ),
//                                   errorWidget: (context, url, error) => Container(
//                                     color: const Color(0xFF2A2A2A),
//                                     child: Center(
//                                       child: Icon(
//                                         Icons.movie_outlined,
//                                         color: Colors.white.withOpacity(0.3),
//                                         size: 40,
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               : Container(
//                                   color: const Color(0xFF2A2A2A),
//                                   child: Center(
//                                     child: Icon(
//                                       Icons.movie_outlined,
//                                       color: Colors.white.withOpacity(0.3),
//                                       size: 40,
//                                     ),
//                                   ),
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
                      
//                       // Movie Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               maxLines: 3,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Release Date
//                             if (releaseDate.isNotEmpty)
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFF2A2A2A),
//                                   borderRadius: BorderRadius.circular(6),
//                                 ),
//                                 child: Text(
//                                   releaseDate,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.8),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Rating
//                             if (rating > 0)
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.star,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '${rating.toStringAsFixed(1)}/10',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Popularity
//                             if (popularity > 0)
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.trending_up,
//                                     color: Colors.blue,
//                                     size: 16,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     'ความนิยม ${popularity.toStringAsFixed(0)}',
//                                     style: TextStyle(
//                                       color: Colors.white.withOpacity(0.8),
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   const SizedBox(height: 24),
                  
//                   // Overview
//                   const Text(
//                     'เรื่องย่อ',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       overview.isEmpty ? "ไม่มีเรื่องย่อ" : overview,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.9),
//                         fontSize: 14,
//                         height: 1.5,
//                       ),
//                     ),
//                   ),
                  
//                   const SizedBox(height: 24),
                  
//                   // Action Buttons
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () => Navigator.pop(context),
//                           style: OutlinedButton.styleFrom(
//                             side: BorderSide(
//                               color: Colors.white.withOpacity(0.3),
//                             ),
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text(
//                             'ปิด',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {
//                             Navigator.pop(context);
//                             // TODO: Navigate to movie detail page or play movie
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text('เปิดหนัง: $title'),
//                                 backgroundColor: const Color(0xFF2A2A2A),
//                               ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: Colors.black,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text(
//                             'ดูหนัง',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   // Bottom padding for safe area
//                   SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Top Navigation
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.arrow_back, color: Colors.black),
//                   ),
//                   const Text(
//                     'ค้นหาหนัง',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.filter_list, color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),

//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2A2A2A),
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.1),
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: _ctrl,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           hintText: "พิมพ์ชื่อหนัง...",
//                           hintStyle: TextStyle(
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 16,
//                           ),
//                         ),
//                         onSubmitted: (_) => _search(),
//                       ),
//                     ),
//                     Container(
//                       margin: const EdgeInsets.only(right: 8),
//                       child: Material(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         child: InkWell(
//                           onTap: _search,
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             child: const Icon(
//                               Icons.search,
//                               color: Colors.black,
//                               size: 20,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Loading Indicator
//             if (_loading)
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 child: LinearProgressIndicator(
//                   backgroundColor: const Color(0xFF2A2A2A),
//                   valueColor: AlwaysStoppedAnimation<Color>(
//                     Colors.white.withOpacity(0.8),
//                   ),
//                 ),
//               ),

//             // Error Message
//             if (_error.isNotEmpty)
//               Container(
//                 margin: const EdgeInsets.all(16),
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     color: Colors.red.withOpacity(0.3),
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.error_outline,
//                       color: Colors.red.withOpacity(0.8),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(
//                         _error,
//                         style: TextStyle(
//                           color: Colors.red.withOpacity(0.8),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Section
//             if (_results.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'ผลการค้นหา (${_results.length})',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'ดูทั้งหมด ›',
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.6),
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Grid
//             Expanded(
//               child: _results.isEmpty && !_loading && _error.isEmpty
//                   ? _buildEmptyState()
//                   : Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: GridView.builder(
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           childAspectRatio: 0.6,
//                           crossAxisSpacing: 12,
//                           mainAxisSpacing: 12,
//                         ),
//                         itemCount: _results.length,
//                         itemBuilder: (context, i) {
//                           final item = _results[i];
//                           final poster = _tmdb.imageUrl(item['poster_path']);
//                           final title = item['title'] ?? "-";
//                           final releaseDate = item['release_date'] ?? "";
//                           final rating = item['vote_average']?.toDouble() ?? 0.0;

//                           return InkWell(
//                             onTap: () {
//                               _showMovieDetails(context, item);
//                             },
//                             borderRadius: BorderRadius.circular(16),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(16),
//                                 color: const Color(0xFF2A2A2A),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   // Movie Poster
//                                   Expanded(
//                                     flex: 5,
//                                     child: Container(
//                                       width: double.infinity,
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         color: const Color(0xFF1A1A1A),
//                                       ),
//                                       child: ClipRRect(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         child: poster.isNotEmpty
//                                             ? Stack(
//                                                 children: [
//                                                   CachedNetworkImage(
//                                                     imageUrl: poster,
//                                                     width: double.infinity,
//                                                     height: double.infinity,
//                                                     fit: BoxFit.cover,
//                                                     placeholder: (context, url) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     errorWidget: (context, url, error) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   // Rating badge
//                                                   if (rating > 0)
//                                                     Positioned(
//                                                       top: 8,
//                                                       right: 8,
//                                                       child: Container(
//                                                         padding: const EdgeInsets.symmetric(
//                                                           horizontal: 8,
//                                                           vertical: 4,
//                                                         ),
//                                                         decoration: BoxDecoration(
//                                                           color: Colors.black.withOpacity(0.7),
//                                                           borderRadius: BorderRadius.circular(8),
//                                                         ),
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.min,
//                                                           children: [
//                                                             const Icon(
//                                                               Icons.star,
//                                                               color: Colors.amber,
//                                                               size: 12,
//                                                             ),
//                                                             const SizedBox(width: 2),
//                                                             Text(
//                                                               rating.toStringAsFixed(1),
//                                                               style: const TextStyle(
//                                                                 color: Colors.white,
//                                                                 fontSize: 10,
//                                                                 fontWeight: FontWeight.bold,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   // Play button overlay
//                                                   Container(
//                                                     decoration: BoxDecoration(
//                                                       gradient: LinearGradient(
//                                                         begin: Alignment.topCenter,
//                                                         end: Alignment.bottomCenter,
//                                                         colors: [
//                                                           Colors.transparent,
//                                                           Colors.black.withOpacity(0.3),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     child: const Center(
//                                                       child: Icon(
//                                                         Icons.play_circle_fill,
//                                                         color: Colors.white,
//                                                         size: 40,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               )
//                                             : Container(
//                                                 color: const Color(0xFF1A1A1A),
//                                                 child: Center(
//                                                   child: Icon(
//                                                     Icons.movie_outlined,
//                                                     color: Colors.white.withOpacity(0.3),
//                                                     size: 40,
//                                                   ),
//                                                 ),
//                                               ),
//                                       ),
//                                     ),
//                                   ),

//                                   // Movie Info
//                                   Expanded(
//                                     flex: 2,
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(12),
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             title,
//                                             style: const TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                             maxLines: 2,
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                           const SizedBox(height: 4),
//                                           if (releaseDate.isNotEmpty)
//                                             Text(
//                                               releaseDate.split('-')[0], // Show only year
//                                               style: TextStyle(
//                                                 color: Colors.white.withOpacity(0.6),
//                                                 fontSize: 12,
//                                               ),
//                                             ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: const Color(0xFF2A2A2A),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Icon(
//               Icons.search,
//               size: 60,
//               color: Colors.white.withOpacity(0.3),
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'ค้นหาหนังที่คุณชื่นชอบ',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'พิมพ์ชื่อหนังในช่องค้นหาเพื่อเริ่มต้น',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.6),
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }







// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../services/tmdb_service.dart';

// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   final _ctrl = TextEditingController();
//   List<dynamic> _results = [];
//   bool _loading = false;
//   String _error = "";

//   late TmdbService _tmdb;

//   @override
//   void initState() {
//     super.initState();
//     _tmdb = TmdbService(apiKey: "30c5774aca8c2552da7fb92503b85324");
//   }

//   Future<void> _search() async {
//     final q = _ctrl.text.trim();
//     if (q.isEmpty) return;
//     setState(() {
//       _loading = true;
//       _error = "";
//     });
//     try {
//       final items = await _tmdb.searchMovies(q);
//       setState(() => _results = items);
//     } catch (e) {
//       setState(() => _error = e.toString());
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   // แสดงรายละเอียดหนังใน Bottom Sheet
//   void _showMovieDetails(BuildContext context, Map<String, dynamic> movie) {
//     final poster = _tmdb.imageUrl(movie['poster_path']);
//     final title = movie['title'] ?? "No Title";
//     final overview = movie['overview'] ?? "No Detail";
//     final releaseDate = movie['release_date'] ?? "";
//     final rating = movie['vote_average']?.toDouble() ?? 0.0;
//     final popularity = movie['popularity']?.toDouble() ?? 0.0;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       useSafeArea: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return Container(
//           decoration: const BoxDecoration(
//             color: Color(0xFF121212),
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Handle bar
//                   Center(
//                     child: Container(
//                       margin: const EdgeInsets.only(top: 12, bottom: 20),
//                       width: 40,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.3),
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ),
                  
//                   // Movie Header
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Movie Poster
//                       Container(
//                         width: 120,
//                         height: 180,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           color: const Color(0xFF2A2A2A),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: poster.isNotEmpty
//                               ? CachedNetworkImage(
//                                   imageUrl: poster,
//                                   fit: BoxFit.cover,
//                                   placeholder: (context, url) => Container(
//                                     color: const Color(0xFF2A2A2A),
//                                     child: Center(
//                                       child: Icon(
//                                         Icons.movie_outlined,
//                                         color: Colors.white.withOpacity(0.3),
//                                         size: 40,
//                                       ),
//                                     ),
//                                   ),
//                                   errorWidget: (context, url, error) => Container(
//                                     color: const Color(0xFF2A2A2A),
//                                     child: Center(
//                                       child: Icon(
//                                         Icons.movie_outlined,
//                                         color: Colors.white.withOpacity(0.3),
//                                         size: 40,
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               : Container(
//                                   color: const Color(0xFF2A2A2A),
//                                   child: Center(
//                                     child: Icon(
//                                       Icons.movie_outlined,
//                                       color: Colors.white.withOpacity(0.3),
//                                       size: 40,
//                                     ),
//                                   ),
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
                      
//                       // Movie Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               maxLines: 3,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Release Date
//                             if (releaseDate.isNotEmpty)
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFF2A2A2A),
//                                   borderRadius: BorderRadius.circular(6),
//                                 ),
//                                 child: Text(
//                                   releaseDate,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.8),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Rating
//                             if (rating > 0)
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.star,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '${rating.toStringAsFixed(1)}/10',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Popularity
//                             if (popularity > 0)
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.trending_up,
//                                     color: Colors.blue,
//                                     size: 16,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     'Popularity ${popularity.toStringAsFixed(0)}',
//                                     style: TextStyle(
//                                       color: Colors.white.withOpacity(0.8),
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   const SizedBox(height: 24),
                  
//                   // Overview
//                   const Text(
//                     'Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       overview.isEmpty ? "No Overview" : overview,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.9),
//                         fontSize: 14,
//                         height: 1.5,
//                       ),
//                     ),
//                   ),
                  
//                   const SizedBox(height: 24),
                  
//                   // Action Buttons
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () => Navigator.pop(context),
//                           style: OutlinedButton.styleFrom(
//                             side: BorderSide(
//                               color: Colors.white.withOpacity(0.3),
//                             ),
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text(
//                             'Close',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {
//                             Navigator.pop(context);
//                             // TODO: Navigate to movie detail page or play movie
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text('Play: $title'),
//                                 backgroundColor: const Color(0xFF2A2A2A),
//                               ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: Colors.black,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text(
//                             'Watch Movie',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   // Bottom padding for safe area
//                   SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Top Navigation
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.arrow_back, color: Colors.black),
//                   ),
//                   const Text(
//                     'Search Movies',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.filter_list, color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),

//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2A2A2A),
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.1),
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: _ctrl,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           hintText: "Type movie name...",
//                           hintStyle: TextStyle(
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 16,
//                           ),
//                         ),
//                         onSubmitted: (_) => _search(),
//                       ),
//                     ),
//                     Container(
//                       margin: const EdgeInsets.only(right: 8),
//                       child: Material(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         child: InkWell(
//                           onTap: _search,
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             child: const Icon(
//                               Icons.search,
//                               color: Colors.black,
//                               size: 20,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Loading Indicator
//             if (_loading)
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 child: LinearProgressIndicator(
//                   backgroundColor: const Color(0xFF2A2A2A),
//                   valueColor: AlwaysStoppedAnimation<Color>(
//                     Colors.white.withOpacity(0.8),
//                   ),
//                 ),
//               ),

//             // Error Message
//             if (_error.isNotEmpty)
//               Container(
//                 margin: const EdgeInsets.all(16),
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     color: Colors.red.withOpacity(0.3),
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.error_outline,
//                       color: Colors.red.withOpacity(0.8),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(
//                         _error,
//                         style: TextStyle(
//                           color: Colors.red.withOpacity(0.8),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Section
//             if (_results.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Results (${_results.length})',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'View All ›',
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.6),
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Grid
//             Expanded(
//               child: _results.isEmpty && !_loading && _error.isEmpty
//                   ? _buildEmptyState()
//                   : Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: GridView.builder(
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           childAspectRatio: 0.6,
//                           crossAxisSpacing: 12,
//                           mainAxisSpacing: 12,
//                         ),
//                         itemCount: _results.length,
//                         itemBuilder: (context, i) {
//                           final item = _results[i];
//                           final poster = _tmdb.imageUrl(item['poster_path']);
//                           final title = item['title'] ?? "-";
//                           final releaseDate = item['release_date'] ?? "";
//                           final rating = item['vote_average']?.toDouble() ?? 0.0;

//                           return InkWell(
//                             onTap: () {
//                               _showMovieDetails(context, item);
//                             },
//                             borderRadius: BorderRadius.circular(16),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(16),
//                                 color: const Color(0xFF2A2A2A),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   // Movie Poster
//                                   Expanded(
//                                     flex: 5,
//                                     child: Container(
//                                       width: double.infinity,
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         color: const Color(0xFF1A1A1A),
//                                       ),
//                                       child: ClipRRect(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         child: poster.isNotEmpty
//                                             ? Stack(
//                                                 children: [
//                                                   CachedNetworkImage(
//                                                     imageUrl: poster,
//                                                     width: double.infinity,
//                                                     height: double.infinity,
//                                                     fit: BoxFit.cover,
//                                                     placeholder: (context, url) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     errorWidget: (context, url, error) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   // Rating badge
//                                                   if (rating > 0)
//                                                     Positioned(
//                                                       top: 8,
//                                                       right: 8,
//                                                       child: Container(
//                                                         padding: const EdgeInsets.symmetric(
//                                                           horizontal: 8,
//                                                           vertical: 4,
//                                                         ),
//                                                         decoration: BoxDecoration(
//                                                           color: Colors.black.withOpacity(0.7),
//                                                           borderRadius: BorderRadius.circular(8),
//                                                         ),
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.min,
//                                                           children: [
//                                                             const Icon(
//                                                               Icons.star,
//                                                               color: Colors.amber,
//                                                               size: 12,
//                                                             ),
//                                                             const SizedBox(width: 2),
//                                                             Text(
//                                                               rating.toStringAsFixed(1),
//                                                               style: const TextStyle(
//                                                                 color: Colors.white,
//                                                                 fontSize: 10,
//                                                                 fontWeight: FontWeight.bold,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   // Play button overlay
//                                                   Container(
//                                                     decoration: BoxDecoration(
//                                                       gradient: LinearGradient(
//                                                         begin: Alignment.topCenter,
//                                                         end: Alignment.bottomCenter,
//                                                         colors: [
//                                                           Colors.transparent,
//                                                           Colors.black.withOpacity(0.3),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     child: const Center(
//                                                       child: Icon(
//                                                         Icons.play_circle_fill,
//                                                         color: Colors.white,
//                                                         size: 40,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               )
//                                             : Container(
//                                                 color: const Color(0xFF1A1A1A),
//                                                 child: Center(
//                                                   child: Icon(
//                                                     Icons.movie_outlined,
//                                                     color: Colors.white.withOpacity(0.3),
//                                                     size: 40,
//                                                   ),
//                                                 ),
//                                               ),
//                                       ),
//                                     ),
//                                   ),

//                                   // Movie Info
//                                   Expanded(
//                                     flex: 2,
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(12),
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             title,
//                                             style: const TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                             maxLines: 2,
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                           const SizedBox(height: 4),
//                                           if (releaseDate.isNotEmpty)
//                                             Text(
//                                               releaseDate.split('-')[0], // Show only year
//                                               style: TextStyle(
//                                                 color: Colors.white.withOpacity(0.6),
//                                                 fontSize: 12,
//                                               ),
//                                             ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: const Color(0xFF2A2A2A),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Icon(
//               Icons.search,
//               size: 60,
//               color: Colors.white.withOpacity(0.3),
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'Search for your favorite movies',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Type movie name in the search box to get started',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.6),
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }











// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:ggez2/Screen/movie_detail_page.dart';// ✅ เพิ่ม import เพื่อไปหน้ารายละเอียด
// import '../services/tmdb_service.dart';
 

// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   final _ctrl = TextEditingController();
//   List<dynamic> _results = [];
//   bool _loading = false;
//   String _error = "";

//   late TmdbService _tmdb;

//   @override
//   void initState() {
//     super.initState();
//     // แนะนำเปลี่ยนเป็น fromEnvironment ในโปรดักชัน
//     _tmdb = TmdbService(apiKey: "30c5774aca8c2552da7fb92503b85324");
//   }

//   Future<void> _search() async {
//     final q = _ctrl.text.trim();
//     if (q.isEmpty) return;
//     setState(() {
//       _loading = true;
//       _error = "";
//     });
//     try {
//       // ✅ ขอผลลัพธ์เป็นภาษาอังกฤษ เพื่อให้ overview เป็น EN
//       final items = await _tmdb.searchMovies(q, language: 'en-US');
//       setState(() => _results = items);
//     } catch (e) {
//       setState(() => _error = e.toString());
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   // แสดงรายละเอียดสั้นแบบ Bottom Sheet + ปุ่มไปหน้าเต็ม
//   void _showMovieDetails(BuildContext context, Map<String, dynamic> movie) {
//     final poster = _tmdb.imageUrl(movie['poster_path']);
//     final title = movie['title'] ?? "No Title";
//     final overview = movie['overview'] ?? "No Detail";
//     final releaseDate = movie['release_date'] ?? "";
//     final rating = (movie['vote_average'] as num?)?.toDouble() ?? 0.0;
//     final popularity = (movie['popularity'] as num?)?.toDouble() ?? 0.0;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       useSafeArea: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return Container(
//           decoration: const BoxDecoration(
//             color: Color(0xFF121212),
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Handle bar
//                   Center(
//                     child: Container(
//                       margin: const EdgeInsets.only(top: 12, bottom: 20),
//                       width: 40,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.3),
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ),

//                   // Header
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Poster
//                       Container(
//                         width: 120,
//                         height: 180,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           color: const Color(0xFF2A2A2A),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: poster.isNotEmpty
//                               ? CachedNetworkImage(
//                                   imageUrl: poster,
//                                   fit: BoxFit.cover,
//                                   placeholder: (context, url) => Container(
//                                     color: const Color(0xFF2A2A2A),
//                                     child: Center(
//                                       child: Icon(
//                                         Icons.movie_outlined,
//                                         color: Colors.white.withOpacity(0.3),
//                                         size: 40,
//                                       ),
//                                     ),
//                                   ),
//                                   errorWidget: (context, url, error) => Container(
//                                     color: const Color(0xFF2A2A2A),
//                                     child: Center(
//                                       child: Icon(
//                                         Icons.movie_outlined,
//                                         color: Colors.white.withOpacity(0.3),
//                                         size: 40,
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               : Container(
//                                   color: const Color(0xFF2A2A2A),
//                                   child: Center(
//                                     child: Icon(
//                                       Icons.movie_outlined,
//                                       color: Colors.white.withOpacity(0.3),
//                                       size: 40,
//                                     ),
//                                   ),
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),

//                       // Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               maxLines: 3,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             const SizedBox(height: 8),

//                             if (releaseDate.isNotEmpty)
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFF2A2A2A),
//                                   borderRadius: BorderRadius.circular(6),
//                                 ),
//                                 child: Text(
//                                   releaseDate,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.8),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ),
//                             const SizedBox(height: 8),

//                             if (rating > 0)
//                               Row(
//                                 children: [
//                                   const Icon(Icons.star, color: Colors.amber, size: 16),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '${rating.toStringAsFixed(1)}/10',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             const SizedBox(height: 8),

//                             if (popularity > 0)
//                               Row(
//                                 children: [
//                                   const Icon(Icons.trending_up, color: Colors.blue, size: 16),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     'Popularity ${popularity.toStringAsFixed(0)}',
//                                     style: TextStyle(
//                                       color: Colors.white.withOpacity(0.8),
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   // Overview
//                   const Text(
//                     'Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       overview.isEmpty ? "No Overview" : overview,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.9),
//                         fontSize: 14,
//                         height: 1.5,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Action Buttons
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () => Navigator.pop(context),
//                           style: OutlinedButton.styleFrom(
//                             side: BorderSide(color: Colors.white.withOpacity(0.3)),
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           ),
//                           child: const Text('Close', style: TextStyle(color: Colors.white, fontSize: 16)),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {
//                             Navigator.pop(context);
//                             // ✅ เปิดหน้าเต็ม
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => MovieDetailPage(
//                                   movieId: (movie['id'] as int),
//                                   tmdb: _tmdb,
//                                   language: 'en-US',
//                                 ),
//                               ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: Colors.black,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           ),
//                           child: const Text('View Details',
//                               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                         ),
//                       ),
//                     ],
//                   ),

//                   SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Top Navigation
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // ปุ่ม back (ถ้าอยู่ในโฟลว์ที่มี navigator)
//                   GestureDetector(
//                     onTap: () {
//                       if (Navigator.of(context).canPop()) Navigator.of(context).pop();
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const Icon(Icons.arrow_back, color: Colors.black),
//                     ),
//                   ),
//                   const Text(
//                     'Search Movies',
//                     style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.filter_list, color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),

//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2A2A2A),
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: _ctrl,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           hintText: "Type movie name...",
//                           hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
//                           prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.6)),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                         ),
//                         onSubmitted: (_) => _search(),
//                       ),
//                     ),
//                     Container(
//                       margin: const EdgeInsets.only(right: 8),
//                       child: Material(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         child: InkWell(
//                           onTap: _search,
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             child: const Icon(Icons.search, color: Colors.black, size: 20),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Loading
//             if (_loading)
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 child: LinearProgressIndicator(
//                   backgroundColor: const Color(0xFF2A2A2A),
//                   valueColor: AlwaysStoppedAnimation<Color>(Colors.white.withOpacity(0.8)),
//                 ),
//               ),

//             // Error
//             if (_error.isNotEmpty)
//               Container(
//                 margin: const EdgeInsets.all(16),
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.red.withOpacity(0.3), width: 1),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(Icons.error_outline, color: Colors.red.withOpacity(0.8)),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(_error, style: TextStyle(color: Colors.red.withOpacity(0.8))),
//                     ),
//                   ],
//                 ),
//               ),

//             // Results Header
//             if (_results.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Results (${_results.length})',
//                       style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     Text('View All ›', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
//                   ],
//                 ),
//               ),

//             // Results Grid
//             Expanded(
//               child: _results.isEmpty && !_loading && _error.isEmpty
//                   ? _buildEmptyState()
//                   : Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: GridView.builder(
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           childAspectRatio: 0.6,
//                           crossAxisSpacing: 12,
//                           mainAxisSpacing: 12,
//                         ),
//                         itemCount: _results.length,
//                         itemBuilder: (context, i) {
//                           final item = _results[i];
//                           final poster = _tmdb.imageUrl(item['poster_path']);
//                           final title = item['title'] ?? "-";
//                           final releaseDate = item['release_date'] ?? "";
//                           final rating = (item['vote_average'] as num?)?.toDouble() ?? 0.0;

//                           return InkWell(
//                             // ✅ แตะการ์ด → เปิด BottomSheet (และมีปุ่มไปหน้าเต็ม)
//                             onTap: () => _showMovieDetails(context, item),
//                             borderRadius: BorderRadius.circular(16),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(16),
//                                 color: const Color(0xFF2A2A2A),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   // Poster
//                                   Expanded(
//                                     flex: 5,
//                                     child: Container(
//                                       width: double.infinity,
//                                       decoration: const BoxDecoration(
//                                         borderRadius: BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         color: Color(0xFF1A1A1A),
//                                       ),
//                                       child: ClipRRect(
//                                         borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(16),
//                                           topRight: Radius.circular(16),
//                                         ),
//                                         child: poster.isNotEmpty
//                                             ? Stack(
//                                                 children: [
//                                                   CachedNetworkImage(
//                                                     imageUrl: poster,
//                                                     width: double.infinity,
//                                                     height: double.infinity,
//                                                     fit: BoxFit.cover,
//                                                     placeholder: (context, url) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     errorWidget: (context, url, error) => Container(
//                                                       color: const Color(0xFF1A1A1A),
//                                                       child: Center(
//                                                         child: Icon(
//                                                           Icons.movie_outlined,
//                                                           color: Colors.white.withOpacity(0.3),
//                                                           size: 40,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   // Rating badge
//                                                   if (rating > 0)
//                                                     Positioned(
//                                                       top: 8,
//                                                       right: 8,
//                                                       child: Container(
//                                                         padding:
//                                                             const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                                         decoration: BoxDecoration(
//                                                           color: Colors.black.withOpacity(0.7),
//                                                           borderRadius: BorderRadius.circular(8),
//                                                         ),
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.min,
//                                                           children: [
//                                                             const Icon(Icons.star, color: Colors.amber, size: 12),
//                                                             const SizedBox(width: 2),
//                                                             Text(
//                                                               rating.toStringAsFixed(1),
//                                                               style: const TextStyle(
//                                                                 color: Colors.white,
//                                                                 fontSize: 10,
//                                                                 fontWeight: FontWeight.bold,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   // Overlay
//                                                   Container(
//                                                     decoration: const BoxDecoration(
//                                                       gradient: LinearGradient(
//                                                         begin: Alignment.topCenter,
//                                                         end: Alignment.bottomCenter,
//                                                         colors: [Colors.transparent, Colors.black54],
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               )
//                                             : Container(
//                                                 color: const Color(0xFF1A1A1A),
//                                                 child: Center(
//                                                   child: Icon(
//                                                     Icons.movie_outlined,
//                                                     color: Colors.white.withOpacity(0.3),
//                                                     size: 40,
//                                                   ),
//                                                 ),
//                                               ),
//                                       ),
//                                     ),
//                                   ),

//                                   // Info
//                                   Expanded(
//                                     flex: 2,
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(12),
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             title,
//                                             style: const TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                             maxLines: 2,
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                           const SizedBox(height: 4),
//                                           if (releaseDate.isNotEmpty)
//                                             Text(
//                                               releaseDate.split('-')[0], // year only
//                                               style: TextStyle(
//                                                 color: Colors.white.withOpacity(0.6),
//                                                 fontSize: 12,
//                                               ),
//                                             ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: const Color(0xFF2A2A2A),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Icon(Icons.search, size: 60, color: Colors.white.withOpacity(0.3)),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'Search for your favorite movies',
//             style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Type movie name in the search box to get started',
//             style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }






















import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ggez2/Screen/movie_detail_page.dart';// ✅ เพิ่ม import เพื่อไปหน้ารายละเอียด
import '../services/tmdb_service.dart';
 

// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// SearchPage
class SearchPage extends StatefulWidget {
  final TmdbService tmdbService;
  
  const SearchPage({super.key, required this.tmdbService});
  
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _ctrl = TextEditingController();
  List<dynamic> _results = [];
  bool _loading = false;
  String _error = "";

  late TmdbService _tmdb;

  @override
  void initState() {
    super.initState();
    // แนะนำเปลี่ยนเป็น fromEnvironment ในโปรดักชัน
    _tmdb = TmdbService(apiKey: "30c5774aca8c2552da7fb92503b85324");
  }

  Future<void> _search() async {
    final q = _ctrl.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _loading = true;
      _error = "";
    });
    try {
      // ✅ ขอผลลัพธ์เป็นภาษาอังกฤษ เพื่อให้ overview เป็น EN
      final items = await _tmdb.searchMovies(q, language: 'en-US');
      setState(() => _results = items);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  // แสดงรายละเอียดสั้นแบบ Bottom Sheet + ปุ่มไปหน้าเต็ม
  void _showMovieDetails(BuildContext context, Map<String, dynamic> movie) {
    final poster = _tmdb.imageUrl(movie['poster_path']);
    final title = movie['title'] ?? "No Title";
    final overview = movie['overview'] ?? "No Detail";
    final releaseDate = movie['release_date'] ?? "";
    final rating = (movie['vote_average'] as num?)?.toDouble() ?? 0.0;
    final popularity = (movie['popularity'] as num?)?.toDouble() ?? 0.0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF121212),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle bar
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 12, bottom: 20),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),

                  // Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Poster
                      Container(
                        width: 120,
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: const Color(0xFF2A2A2A),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: poster.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: poster,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    color: const Color(0xFF2A2A2A),
                                    child: Center(
                                      child: Icon(
                                        Icons.movie_outlined,
                                        color: Colors.white.withOpacity(0.3),
                                        size: 40,
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Container(
                                    color: const Color(0xFF2A2A2A),
                                    child: Center(
                                      child: Icon(
                                        Icons.movie_outlined,
                                        color: Colors.white.withOpacity(0.3),
                                        size: 40,
                                      ),
                                    ),
                                  ),
                                )
                              : Container(
                                  color: const Color(0xFF2A2A2A),
                                  child: Center(
                                    child: Icon(
                                      Icons.movie_outlined,
                                      color: Colors.white.withOpacity(0.3),
                                      size: 40,
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),

                            if (releaseDate.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2A2A2A),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  releaseDate,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 8),

                            if (rating > 0)
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${rating.toStringAsFixed(1)}/10',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            const SizedBox(height: 8),

                            if (popularity > 0)
                              Row(
                                children: [
                                  const Icon(Icons.trending_up, color: Colors.blue, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Popularity ${popularity.toStringAsFixed(0)}',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Overview
                  const Text(
                    'Overview',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      overview.isEmpty ? "No Overview" : overview,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.white.withOpacity(0.3)),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Close', style: TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            // ✅ เปิดหน้าเต็ม
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MovieDetailPage(
                                  movieId: (movie['id'] as int),
                                  tmdb: _tmdb,
                                  language: 'en-US',
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('View Details',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            // Top Navigation
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: const Text(
                  'Search Movies',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Type movie name...",
                          hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                          prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.6)),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        ),
                        onSubmitted: (_) => _search(),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          onTap: _search,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            child: const Icon(Icons.search, color: Colors.black, size: 20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Loading
            if (_loading)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: LinearProgressIndicator(
                  backgroundColor: const Color(0xFF2A2A2A),
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white.withOpacity(0.8)),
                ),
              ),

            // Error
            if (_error.isNotEmpty)
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.withOpacity(0.3), width: 1),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red.withOpacity(0.8)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(_error, style: TextStyle(color: Colors.red.withOpacity(0.8))),
                    ),
                  ],
                ),
              ),

            // Results Header
            if (_results.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Results (${_results.length})',
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text('View All ›', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
                  ],
                ),
              ),

            // Results Grid
            Expanded(
              child: _results.isEmpty && !_loading && _error.isEmpty
                  ? _buildEmptyState()
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.6,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: _results.length,
                        itemBuilder: (context, i) {
                          final item = _results[i];
                          final poster = _tmdb.imageUrl(item['poster_path']);
                          final title = item['title'] ?? "-";
                          final releaseDate = item['release_date'] ?? "";
                          final rating = (item['vote_average'] as num?)?.toDouble() ?? 0.0;

                          return InkWell(
                            // ✅ แตะการ์ด → เปิด BottomSheet (และมีปุ่มไปหน้าเต็ม)
                            onTap: () => _showMovieDetails(context, item),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFF2A2A2A),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Poster
                                  Expanded(
                                    flex: 5,
                                    child: Container(
                                      width: double.infinity,
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(16),
                                          topRight: Radius.circular(16),
                                        ),
                                        color: Color(0xFF1A1A1A),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(16),
                                          topRight: Radius.circular(16),
                                        ),
                                        child: poster.isNotEmpty
                                            ? Stack(
                                                children: [
                                                  CachedNetworkImage(
                                                    imageUrl: poster,
                                                    width: double.infinity,
                                                    height: double.infinity,
                                                    fit: BoxFit.cover,
                                                    placeholder: (context, url) => Container(
                                                      color: const Color(0xFF1A1A1A),
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.movie_outlined,
                                                          color: Colors.white.withOpacity(0.3),
                                                          size: 40,
                                                        ),
                                                      ),
                                                    ),
                                                    errorWidget: (context, url, error) => Container(
                                                      color: const Color(0xFF1A1A1A),
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.movie_outlined,
                                                          color: Colors.white.withOpacity(0.3),
                                                          size: 40,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Rating badge
                                                  if (rating > 0)
                                                    Positioned(
                                                      top: 8,
                                                      right: 8,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                        decoration: BoxDecoration(
                                                          color: Colors.black.withOpacity(0.7),
                                                          borderRadius: BorderRadius.circular(8),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            const Icon(Icons.star, color: Colors.amber, size: 12),
                                                            const SizedBox(width: 2),
                                                            Text(
                                                              rating.toStringAsFixed(1),
                                                              style: const TextStyle(
                                                                color: Colors.white,
                                                                fontSize: 10,
                                                                fontWeight: FontWeight.bold,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  // Overlay
                                                  Container(
                                                    decoration: const BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin: Alignment.topCenter,
                                                        end: Alignment.bottomCenter,
                                                        colors: [Colors.transparent, Colors.black54],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : Container(
                                                color: const Color(0xFF1A1A1A),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.movie_outlined,
                                                    color: Colors.white.withOpacity(0.3),
                                                    size: 40,
                                                  ),
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),

                                  // Info
                                  Expanded(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            title,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          if (releaseDate.isNotEmpty)
                                            Text(
                                              releaseDate.split('-')[0], // year only
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(0.6),
                                                fontSize: 12,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.search, size: 60, color: Colors.white.withOpacity(0.3)),
          ),
          const SizedBox(height: 24),
          Text(
            'Search for your favorite movies',
            style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Type movie name in the search box to get started',
            style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

