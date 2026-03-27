// import 'package:flutter/material.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieDetailPage extends StatefulWidget {
//   final int movieId;
//   final TmdbService tmdb;
//   final String language; // 'en-US' หรือ 'th-TH'

//   const MovieDetailPage({
//     super.key,
//     required this.movieId,
//     required this.tmdb,
//     this.language = 'en-US',
//   });

//   @override
//   State<MovieDetailPage> createState() => _MovieDetailPageState();
// }

// class _MovieDetailPageState extends State<MovieDetailPage> {
//   late Future<Map<String, dynamic>> _future;

//   @override
//   void initState() {
//     super.initState();
//     _future = widget.tmdb.fetchMovieDetails(widget.movieId, language: widget.language);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 19, 19, 19),
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 19, 19, 19),
//         title: const Text('Movie details'),
//         foregroundColor: Colors.white,
//       ),
//       body: FutureBuilder<Map<String, dynamic>>(
//         future: _future,
//         builder: (context, snap) {
//           if (snap.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (snap.hasError) {
//             return Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Text(
//                   'Failed to load.\n${snap.error}',
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(color: Colors.white),
//                 ),
//               ),
//             );
//           }

//           final m = snap.data!;
//           final tmdb = widget.tmdb;

//           final title = (m['title'] ?? m['name'] ?? '') as String;
//           final overview = (m['overview'] ?? '') as String;
//           final release = (m['release_date'] ?? '') as String;
//           final runtime = (m['runtime'] ?? 0) as int;
//           final vote = ((m['vote_average'] ?? 0) as num).toDouble();
//           final genres = ((m['genres'] as List?) ?? [])
//               .map((g) => g['name'])
//               .whereType<String>()
//               .join(' • ');
//           final poster = tmdb.imageUrl(m['poster_path'], size: 'w500');
//           final backdrop = tmdb.imageUrl(m['backdrop_path'], size: 'w780');

//           return ListView(
//             padding: const EdgeInsets.all(16),
//             children: [
//               if (backdrop.isNotEmpty)
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(16),
//                   child: Image.network(backdrop, fit: BoxFit.cover),
//                 ),
//               const SizedBox(height: 16),

//               Text(title,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     height: 1.2,
//                   )),
//               const SizedBox(height: 8),
//               Text(
//                 [
//                   if (release.isNotEmpty) release,
//                   if (runtime > 0) '${runtime}m',
//                   if (genres.isNotEmpty) genres,
//                 ].join('  •  '),
//                 style: TextStyle(color: Colors.white.withOpacity(0.75)),
//               ),
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   const Icon(Icons.star, color: Colors.amber, size: 18),
//                   const SizedBox(width: 6),
//                   Text(vote.toStringAsFixed(1), style: const TextStyle(color: Colors.white)),
//                 ],
//               ),
//               const SizedBox(height: 16),

//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (poster.isNotEmpty)
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.network(poster, width: 120, height: 180, fit: BoxFit.cover),
//                     ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Text(
//                       overview.isNotEmpty ? overview : 'No overview.',
//                       style: const TextStyle(color: Colors.white, height: 1.5),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 24),
//               if ((m['videos']?['results'] as List?)?.isNotEmpty ?? false) ...[
//                 const Text('Videos',
//                     style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 12),
//                 ...((m['videos']['results'] as List)
//                     .where((v) => v['site'] == 'YouTube')
//                     .take(5)
//                     .map((v) => ListTile(
//                           leading: const Icon(Icons.play_circle_fill, color: Colors.white),
//                           title: Text(v['name'] ?? '-', style: const TextStyle(color: Colors.white)),
//                           subtitle: Text('YouTube • ${v['type'] ?? ''}',
//                               style: TextStyle(color: Colors.white.withOpacity(0.7))),
//                           onTap: () {
//                             // ต้องเพิ่ม url_launcher ถ้าจะเปิดจริง:
//                             // launchUrl(Uri.parse('https://www.youtube.com/watch?v=${v['key']}'));
//                           },
//                         ))),
//               ],
//               const SizedBox(height: 24),
//               if ((m['credits']?['cast'] as List?)?.isNotEmpty ?? false) ...[
//                 const Text('Top Cast',
//                     style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 12),
//                 Wrap(
//                   spacing: 12,
//                   runSpacing: 12,
//                   children: (m['credits']['cast'] as List)
//                       .take(8)
//                       .map((c) {
//                         final profile = tmdb.imageUrl(c['profile_path'], size: 'w185');
//                         final name = (c['name'] ?? '-') as String;
//                         final role = (c['character'] ?? '') as String;
//                         return SizedBox(
//                           width: 120,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(8),
//                                 child: profile.isNotEmpty
//                                     ? Image.network(profile, width: 120, height: 160, fit: BoxFit.cover)
//                                     : Container(width: 120, height: 160, color: Colors.white10,
//                                         child: const Icon(Icons.person, color: Colors.white54)),
//                               ),
//                               const SizedBox(height: 6),
//                               Text(name,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
//                               Text(role,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: TextStyle(color: Colors.white.withOpacity(0.7))),
//                             ],
//                           ),
//                         );
//                       })
//                       .toList(),
//                 ),
//               ],
//             ],
//           );
//         },
//       ),
//     );
//   }
// }







// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/video_player_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieDetailPage extends StatefulWidget {
//   final int movieId;
//   final TmdbService tmdb;
//   final String language;

//   const MovieDetailPage({
//     super.key,
//     required this.movieId,
//     required this.tmdb,
//     this.language = 'en-US',
//   });

//   @override
//   State<MovieDetailPage> createState() => _MovieDetailPageState();
// }

// class _MovieDetailPageState extends State<MovieDetailPage> {
//   bool _loading = true;
//   String _error = '';
//   Map<String, dynamic>? _details;
//   List<dynamic> _videos = []; // ✅ เพิ่มตัวแปรเก็บวิดีโอ

//   @override
//   void initState() {
//     super.initState();
//     _loadDetails();
//   }

//   Future<void> _loadDetails() async {
//     try {
//       // ดึงรายละเอียดหนัง
//       final details = await widget.tmdb.getMovieDetails(
//         widget.movieId,
//         language: widget.language,
//       );
      
//       // ✅ ดึงวิดีโอ (Trailers, Teasers)
//       final videos = await widget.tmdb.getMovieVideos(
//         widget.movieId,
//         language: widget.language,
//       );

//       setState(() {
//         _details = details;
//         _videos = videos;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   // ✅ ฟังก์ชันเปิดวิดีโอ
//   void _playVideo(Map<String, dynamic> video) {
//     final key = video['key'] as String;
//     final name = video['name'] as String;
    
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => VideoPlayerPage(
//           videoKey: key,
//           videoTitle: name,
//         ),
//       ),
//     );
//   }

//   // ✅ หาวิดีโอ Trailer หลัก
//   Map<String, dynamic>? get _mainTrailer {
//     if (_videos.isEmpty) return null;
    
//     // ลองหา Official Trailer ก่อน
//     final trailer = _videos.firstWhere(
//       (v) => (v['type'] == 'Trailer' && v['site'] == 'YouTube'),
//       orElse: () => _videos.firstWhere(
//         (v) => v['site'] == 'YouTube',
//         orElse: () => {},
//       ),
//     );
    
//     return trailer.isEmpty ? null : trailer;
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loading) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//         ),
//         body: const Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (_error.isNotEmpty) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//         ),
//         body: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error: $_error',
//                 style: const TextStyle(color: Colors.white),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     final movie = _details!;
//     final backdropPath = movie['backdrop_path'] ?? movie['poster_path'];
//     final posterPath = movie['poster_path'];
//     final title = movie['title'] ?? movie['name'] ?? 'Unknown';
//     final overview = movie['overview'] ?? 'No description available.';
//     final releaseDate = movie['release_date'] ?? movie['first_air_date'] ?? '';
//     final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
//     final runtime = movie['runtime'] ?? 0;
//     final genres = (movie['genres'] as List<dynamic>?)
//         ?.map((g) => g['name'] as String)
//         .join(', ') ?? '';

//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: CustomScrollView(
//         slivers: [
//           // App Bar with Backdrop
//           SliverAppBar(
//             expandedHeight: 300,
//             pinned: true,
//             backgroundColor: const Color(0xFF121212),
//             flexibleSpace: FlexibleSpaceBar(
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   if (backdropPath != null)
//                     Image.network(
//                       widget.tmdb.imageUrl(backdropPath, size: 'original'),
//                       fit: BoxFit.cover,
//                     ),
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           const Color(0xFF121212).withOpacity(0.7),
//                           const Color(0xFF121212),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // ✅ ปุ่ม Play Trailer
//                   if (_mainTrailer != null)
//                     Center(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.5),
//                           shape: BoxShape.circle,
//                         ),
//                         child: IconButton(
//                           icon: const Icon(
//                             Icons.play_circle_fill,
//                             size: 80,
//                             color: Colors.white,
//                           ),
//                           onPressed: () => _playVideo(_mainTrailer!),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           // Content
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Movie Info Row
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Poster
//                       if (posterPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(posterPath, size: 'w342'),
//                             width: 120,
//                             height: 180,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       const SizedBox(width: 16),
                      
//                       // Title and Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Rating
//                             Row(
//                               children: [
//                                 const Icon(Icons.star, color: Colors.amber, size: 20),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   rating,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Release Date & Runtime
//                             Text(
//                               releaseDate.isNotEmpty ? releaseDate.substring(0, 4) : '',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.7),
//                                 fontSize: 14,
//                               ),
//                             ),
//                             if (runtime > 0)
//                               Text(
//                                 '${runtime} min',
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.7),
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Genres
//                             if (genres.isNotEmpty)
//                               Text(
//                                 genres,
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.6),
//                                   fontSize: 12,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   const SizedBox(height: 24),

//                   // ✅ Videos Section
//                   if (_videos.isNotEmpty) ...[
//                     const Text(
//                       'Trailers & Videos',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     SizedBox(
//                       height: 120,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: _videos.length > 5 ? 5 : _videos.length,
//                         itemBuilder: (context, index) {
//                           final video = _videos[index];
//                           final videoKey = video['key'] as String;
//                           final videoName = video['name'] as String;
//                           final videoType = video['type'] as String;
                          
//                           return GestureDetector(
//                             onTap: () => _playVideo(video),
//                             child: Container(
//                               width: 200,
//                               margin: const EdgeInsets.only(right: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: const Color(0xFF1E1E1E),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Thumbnail
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(8),
//                                     child: Image.network(
//                                       'https://img.youtube.com/vi/$videoKey/hqdefault.jpg',
//                                       width: 200,
//                                       height: 120,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   // Play Icon
//                                   Center(
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.black.withOpacity(0.6),
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: const Icon(
//                                         Icons.play_arrow,
//                                         color: Colors.white,
//                                         size: 30,
//                                       ),
//                                     ),
//                                   ),
//                                   // Type Badge
//                                   Positioned(
//                                     top: 8,
//                                     right: 8,
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 8,
//                                         vertical: 4,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: Colors.red,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: Text(
//                                         videoType,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Title
//                                   Positioned(
//                                     bottom: 0,
//                                     left: 0,
//                                     right: 0,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           bottomLeft: Radius.circular(8),
//                                           bottomRight: Radius.circular(8),
//                                         ),
//                                         gradient: LinearGradient(
//                                           begin: Alignment.topCenter,
//                                           end: Alignment.bottomCenter,
//                                           colors: [
//                                             Colors.transparent,
//                                             Colors.black.withOpacity(0.8),
//                                           ],
//                                         ),
//                                       ),
//                                       child: Text(
//                                         videoName,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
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
//                     const SizedBox(height: 24),
//                   ],

//                   // Overview
//                   const Text(
//                     'Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     overview,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 14,
//                       height: 1.5,
//                     ),
//                   ),
                  
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }









// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/video_player_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieDetailPage extends StatefulWidget {
//   final int movieId;
//   final TmdbService tmdb;
//   final String language;

//   const MovieDetailPage({
//     super.key,
//     required this.movieId,
//     required this.tmdb,
//     this.language = 'en-US',
//   });

//   @override
//   State<MovieDetailPage> createState() => _MovieDetailPageState();
// }

// class _MovieDetailPageState extends State<MovieDetailPage> {
//   bool _loading = true;
//   String _error = '';
//   Map<String, dynamic>? _details;
//   List<dynamic> _videos = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadDetails();
//   }

//   Future<void> _loadDetails() async {
//     try {
//       final details = await widget.tmdb.getMovieDetails(
//         widget.movieId,
//         language: widget.language,
//       );
      
//       final videos = await widget.tmdb.getMovieVideos(
//         widget.movieId,
//         language: widget.language,
//       );

//       setState(() {
//         _details = details;
//         _videos = videos;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   void _playVideo(Map<String, dynamic> video) {
//     final key = video['key'] as String;
//     final name = video['name'] as String;
    
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => VideoPlayerPage(
//           videoKey: key,
//           videoTitle: name,
//         ),
//       ),
//     );
//   }

//   Map<String, dynamic>? get _mainTrailer {
//     if (_videos.isEmpty) return null;
    
//     final trailer = _videos.firstWhere(
//       (v) => (v['type'] == 'Trailer' && v['site'] == 'YouTube'),
//       orElse: () => _videos.firstWhere(
//         (v) => v['site'] == 'YouTube',
//         orElse: () => {},
//       ),
//     );
    
//     return trailer.isEmpty ? null : trailer;
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loading) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: const Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (_error.isNotEmpty) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error: $_error',
//                 style: const TextStyle(color: Colors.white),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     final movie = _details!;
//     final backdropPath = movie['backdrop_path'] ?? movie['poster_path'];
//     final posterPath = movie['poster_path'];
//     final title = movie['title'] ?? movie['name'] ?? 'Unknown';
//     final overview = movie['overview'] ?? 'No description available.';
//     final releaseDate = movie['release_date'] ?? movie['first_air_date'] ?? '';
//     final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
//     final runtime = movie['runtime'] ?? 0;
//     final genres = (movie['genres'] as List<dynamic>?)
//         ?.map((g) => g['name'] as String)
//         .join(', ') ?? '';

//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: CustomScrollView(
//         slivers: [
//           // App Bar with Backdrop
//           SliverAppBar(
//             expandedHeight: 300,
//             pinned: true,
//             backgroundColor: const Color(0xFF121212),
//             leading: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(0.5),
//                   shape: BoxShape.circle,
//                 ),
//                 child: IconButton(
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   onPressed: () => Navigator.pop(context),
//                   padding: EdgeInsets.zero,
//                 ),
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   if (backdropPath != null)
//                     Image.network(
//                       widget.tmdb.imageUrl(backdropPath, size: 'original'),
//                       fit: BoxFit.cover,
//                     ),
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           const Color(0xFF121212).withOpacity(0.7),
//                           const Color(0xFF121212),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // ปุ่ม Play Trailer
//                   if (_mainTrailer != null)
//                     Center(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.5),
//                           shape: BoxShape.circle,
//                         ),
//                         child: IconButton(
//                           icon: const Icon(
//                             Icons.play_circle_fill,
//                             size: 80,
//                             color: Colors.white,
//                           ),
//                           onPressed: () => _playVideo(_mainTrailer!),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           // Content
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Movie Info Row
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Poster
//                       if (posterPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(posterPath, size: 'w342'),
//                             width: 120,
//                             height: 180,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       const SizedBox(width: 16),
                      
//                       // Title and Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Rating
//                             Row(
//                               children: [
//                                 const Icon(Icons.star, color: Colors.amber, size: 20),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   rating,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Release Date & Runtime
//                             Text(
//                               releaseDate.isNotEmpty ? releaseDate.substring(0, 4) : '',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.7),
//                                 fontSize: 14,
//                               ),
//                             ),
//                             if (runtime > 0)
//                               Text(
//                                 '${runtime} min',
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.7),
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Genres
//                             if (genres.isNotEmpty)
//                               Text(
//                                 genres,
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.6),
//                                   fontSize: 12,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   const SizedBox(height: 24),

//                   // Videos Section
//                   if (_videos.isNotEmpty) ...[
//                     const Text(
//                       'Trailers & Videos',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     SizedBox(
//                       height: 120,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: _videos.length > 5 ? 5 : _videos.length,
//                         itemBuilder: (context, index) {
//                           final video = _videos[index];
//                           final videoKey = video['key'] as String;
//                           final videoName = video['name'] as String;
//                           final videoType = video['type'] as String;
                          
//                           return GestureDetector(
//                             onTap: () => _playVideo(video),
//                             child: Container(
//                               width: 200,
//                               margin: const EdgeInsets.only(right: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: const Color(0xFF1E1E1E),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Thumbnail
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(8),
//                                     child: Image.network(
//                                       'https://img.youtube.com/vi/$videoKey/hqdefault.jpg',
//                                       width: 200,
//                                       height: 120,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   // Play Icon
//                                   Center(
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.black.withOpacity(0.6),
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: const Icon(
//                                         Icons.play_arrow,
//                                         color: Colors.white,
//                                         size: 30,
//                                       ),
//                                     ),
//                                   ),
//                                   // Type Badge
//                                   Positioned(
//                                     top: 8,
//                                     right: 8,
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 8,
//                                         vertical: 4,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: Colors.red,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: Text(
//                                         videoType,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Title
//                                   Positioned(
//                                     bottom: 0,
//                                     left: 0,
//                                     right: 0,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           bottomLeft: Radius.circular(8),
//                                           bottomRight: Radius.circular(8),
//                                         ),
//                                         gradient: LinearGradient(
//                                           begin: Alignment.topCenter,
//                                           end: Alignment.bottomCenter,
//                                           colors: [
//                                             Colors.transparent,
//                                             Colors.black.withOpacity(0.8),
//                                           ],
//                                         ),
//                                       ),
//                                       child: Text(
//                                         videoName,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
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
//                     const SizedBox(height: 24),
//                   ],

//                   // Overview
//                   const Text(
//                     'Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     overview,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 14,
//                       height: 1.5,
//                     ),
//                   ),
                  
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/video_player_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieDetailPage extends StatefulWidget {
//   final int movieId;
//   final TmdbService tmdb;
//   final String language;

//   const MovieDetailPage({
//     super.key,
//     required this.movieId,
//     required this.tmdb,
//     this.language = 'en-US',
//   });

//   @override
//   State<MovieDetailPage> createState() => _MovieDetailPageState();
// }

// class _MovieDetailPageState extends State<MovieDetailPage> {
//   bool _loading = true;
//   String _error = '';
//   Map<String, dynamic>? _details;
//   List<dynamic> _videos = [];
//   List<dynamic> _cast = [];
//   Map<String, dynamic> _watchProviders = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadDetails();
//   }

//   Future<void> _loadDetails() async {
//     try {
//       // ดึงข้อมูลหนัง
//       final details = await widget.tmdb.getMovieDetails(
//         widget.movieId,
//         language: widget.language,
//       );
      
//       // ดึงวิดีโอ
//       final videos = await widget.tmdb.getMovieVideos(
//         widget.movieId,
//         language: widget.language,
//       );

//       // ดึงนักแสดง
//       final cast = await widget.tmdb.getMovieCast(
//         widget.movieId,
//         language: widget.language,
//       );

//       // ดึงแพลตฟอร์มที่ดูได้
//       final watchProviders = await widget.tmdb.getMovieWatchProviders(
//         widget.movieId,
//       );

//       setState(() {
//         _details = details;
//         _videos = videos;
//         _cast = cast;
//         _watchProviders = watchProviders;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   void _playVideo(Map<String, dynamic> video) {
//     final key = video['key'] as String;
//     final name = video['name'] as String;
    
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => VideoPlayerPage(
//           videoKey: key,
//           videoTitle: name,
//         ),
//       ),
//     );
//   }

//   Map<String, dynamic>? get _mainTrailer {
//     if (_videos.isEmpty) return null;
    
//     final trailer = _videos.firstWhere(
//       (v) => (v['type'] == 'Trailer' && v['site'] == 'YouTube'),
//       orElse: () => _videos.firstWhere(
//         (v) => v['site'] == 'YouTube',
//         orElse: () => {},
//       ),
//     );
    
//     return trailer.isEmpty ? null : trailer;
//   }

//   // Widget สำหรับแสดง Watch Providers
//   Widget _buildWatchProviders() {
//     // ใช้ TH สำหรับประเทศไทย หรือ US สำหรับอเมริกา
//     final countryCode = widget.language.contains('th') ? 'TH' : 'US';
//     final providers = _watchProviders[countryCode];
    
//     if (providers == null) {
//       return const SizedBox.shrink();
//     }

//     final flatrate = providers['flatrate'] as List<dynamic>?;
//     final rent = providers['rent'] as List<dynamic>?;
//     final buy = providers['buy'] as List<dynamic>?;

//     if (flatrate == null && rent == null && buy == null) {
//       return const SizedBox.shrink();
//     }

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Where to Watch',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
        
//         if (flatrate != null && flatrate.isNotEmpty) ...[
//           Text(
//             'Stream',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: flatrate.length,
//               itemBuilder: (context, index) {
//                 final provider = flatrate[index];
//                 final logoPath = provider['logo_path'] as String?;
//                 final providerName = provider['provider_name'] as String;
                
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   child: Column(
//                     children: [
//                       if (logoPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(logoPath, size: 'w92'),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 12),
//         ],

//         if (rent != null && rent.isNotEmpty) ...[
//           Text(
//             'Rent',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: rent.length,
//               itemBuilder: (context, index) {
//                 final provider = rent[index];
//                 final logoPath = provider['logo_path'] as String?;
                
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   child: Column(
//                     children: [
//                       if (logoPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(logoPath, size: 'w92'),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 12),
//         ],

//         if (buy != null && buy.isNotEmpty) ...[
//           Text(
//             'Buy',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: buy.length,
//               itemBuilder: (context, index) {
//                 final provider = buy[index];
//                 final logoPath = provider['logo_path'] as String?;
                
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   child: Column(
//                     children: [
//                       if (logoPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(logoPath, size: 'w92'),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
        
//         const SizedBox(height: 24),
//       ],
//     );
//   }

//   // Widget สำหรับแสดง Cast
//   Widget _buildCast() {
//     if (_cast.isEmpty) return const SizedBox.shrink();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Top Cast',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         SizedBox(
//           height: 200,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: _cast.length > 10 ? 10 : _cast.length,
//             itemBuilder: (context, index) {
//               final actor = _cast[index];
//               final profilePath = actor['profile_path'] as String?;
//               final name = actor['name'] as String? ?? 'Unknown';
//               final character = actor['character'] as String? ?? '';
              
//               return Container(
//                 width: 120,
//                 margin: const EdgeInsets.only(right: 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: profilePath != null
//                           ? Image.network(
//                               widget.tmdb.imageUrl(profilePath, size: 'w185'),
//                               width: 120,
//                               height: 140,
//                               fit: BoxFit.cover,
//                             )
//                           : Container(
//                               width: 120,
//                               height: 140,
//                               color: const Color(0xFF1E1E1E),
//                               child: const Icon(
//                                 Icons.person,
//                                 color: Colors.white54,
//                                 size: 50,
//                               ),
//                             ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     if (character.isNotEmpty)
//                       Text(
//                         character,
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.6),
//                           fontSize: 11,
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 24),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loading) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: const Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (_error.isNotEmpty) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error: $_error',
//                 style: const TextStyle(color: Colors.white),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     final movie = _details!;
//     final backdropPath = movie['backdrop_path'] ?? movie['poster_path'];
//     final posterPath = movie['poster_path'];
//     final title = movie['title'] ?? movie['name'] ?? 'Unknown';
//     final overview = movie['overview'] ?? 'No description available.';
//     final releaseDate = movie['release_date'] ?? movie['first_air_date'] ?? '';
//     final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
//     final runtime = movie['runtime'] ?? 0;
//     final genres = (movie['genres'] as List<dynamic>?)
//         ?.map((g) => g['name'] as String)
//         .join(', ') ?? '';

//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: CustomScrollView(
//         slivers: [
//           // App Bar with Backdrop
//           SliverAppBar(
//             expandedHeight: 300,
//             pinned: true,
//             backgroundColor: const Color(0xFF121212),
//             leading: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(0.5),
//                   shape: BoxShape.circle,
//                 ),
//                 child: IconButton(
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   onPressed: () => Navigator.pop(context),
//                   padding: EdgeInsets.zero,
//                 ),
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   if (backdropPath != null)
//                     Image.network(
//                       widget.tmdb.imageUrl(backdropPath, size: 'original'),
//                       fit: BoxFit.cover,
//                     ),
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           const Color(0xFF121212).withOpacity(0.7),
//                           const Color(0xFF121212),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // ปุ่ม Play Trailer
//                   if (_mainTrailer != null)
//                     Center(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.5),
//                           shape: BoxShape.circle,
//                         ),
//                         child: IconButton(
//                           icon: const Icon(
//                             Icons.play_circle_fill,
//                             size: 80,
//                             color: Colors.white,
//                           ),
//                           onPressed: () => _playVideo(_mainTrailer!),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           // Content
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Movie Info Row
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Poster
//                       if (posterPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(posterPath, size: 'w342'),
//                             width: 120,
//                             height: 180,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       const SizedBox(width: 16),
                      
//                       // Title and Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Rating
//                             Row(
//                               children: [
//                                 const Icon(Icons.star, color: Colors.amber, size: 20),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   rating,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Release Date & Runtime
//                             Text(
//                               releaseDate.isNotEmpty ? releaseDate.substring(0, 4) : '',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.7),
//                                 fontSize: 14,
//                               ),
//                             ),
//                             if (runtime > 0)
//                               Text(
//                                 '${runtime} min',
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.7),
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Genres
//                             if (genres.isNotEmpty)
//                               Text(
//                                 genres,
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.6),
//                                   fontSize: 12,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   const SizedBox(height: 24),

//                   // Watch Providers Section
//                   _buildWatchProviders(),

//                   // Videos Section
//                   if (_videos.isNotEmpty) ...[
//                     const Text(
//                       'Trailers & Videos',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     SizedBox(
//                       height: 120,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: _videos.length > 5 ? 5 : _videos.length,
//                         itemBuilder: (context, index) {
//                           final video = _videos[index];
//                           final videoKey = video['key'] as String;
//                           final videoName = video['name'] as String;
//                           final videoType = video['type'] as String;
                          
//                           return GestureDetector(
//                             onTap: () => _playVideo(video),
//                             child: Container(
//                               width: 200,
//                               margin: const EdgeInsets.only(right: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: const Color(0xFF1E1E1E),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Thumbnail
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(8),
//                                     child: Image.network(
//                                       'https://img.youtube.com/vi/$videoKey/hqdefault.jpg',
//                                       width: 200,
//                                       height: 120,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   // Play Icon
//                                   Center(
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.black.withOpacity(0.6),
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: const Icon(
//                                         Icons.play_arrow,
//                                         color: Colors.white,
//                                         size: 30,
//                                       ),
//                                     ),
//                                   ),
//                                   // Type Badge
//                                   Positioned(
//                                     top: 8,
//                                     right: 8,
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 8,
//                                         vertical: 4,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: Colors.red,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: Text(
//                                         videoType,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Title
//                                   Positioned(
//                                     bottom: 0,
//                                     left: 0,
//                                     right: 0,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           bottomLeft: Radius.circular(8),
//                                           bottomRight: Radius.circular(8),
//                                         ),
//                                         gradient: LinearGradient(
//                                           begin: Alignment.topCenter,
//                                           end: Alignment.bottomCenter,
//                                           colors: [
//                                             Colors.transparent,
//                                             Colors.black.withOpacity(0.8),
//                                           ],
//                                         ),
//                                       ),
//                                       child: Text(
//                                         videoName,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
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
//                     const SizedBox(height: 24),
//                   ],

//                   // Cast Section
//                   _buildCast(),

//                   // Overview
//                   const Text(
//                     'Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     overview,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 14,
//                       height: 1.5,
//                     ),
//                   ),
                  
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }





// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/video_player_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieDetailPage extends StatefulWidget {
//   final int movieId;
//   final TmdbService tmdb;
//   final String language;

//   const MovieDetailPage({
//     super.key,
//     required this.movieId,
//     required this.tmdb,
//     this.language = 'en-US',
//   });

//   @override
//   State<MovieDetailPage> createState() => _MovieDetailPageState();
// }

// class _MovieDetailPageState extends State<MovieDetailPage> {
//   bool _loading = true;
//   String _error = '';
//   Map<String, dynamic>? _details;
//   List<dynamic> _videos = [];
//   List<dynamic> _cast = [];
//   Map<String, dynamic> _watchProviders = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadDetails();
//   }

//   Future<void> _loadDetails() async {
//     try {
//       // ดึงข้อมูลหนัง
//       final details = await widget.tmdb.getMovieDetails(
//         widget.movieId,
//         language: widget.language,
//       );
      
//       // ดึงวิดีโอ
//       final videos = await widget.tmdb.getMovieVideos(
//         widget.movieId,
//         language: widget.language,
//       );

//       // ดึงนักแสดง
//       final cast = await widget.tmdb.getMovieCast(
//         widget.movieId,
//         language: widget.language,
//       );

//       // ดึงแพลตฟอร์มที่ดูได้
//       final watchProviders = await widget.tmdb.getMovieWatchProviders(
//         widget.movieId,
//       );

//       setState(() {
//         _details = details;
//         _videos = videos;
//         _cast = cast;
//         _watchProviders = watchProviders;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   void _playVideo(Map<String, dynamic> video) {
//     final key = video['key'] as String;
//     final name = video['name'] as String;
    
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => VideoPlayerPage(
//           videoKey: key,
//           videoTitle: name,
//         ),
//       ),
//     );
//   }

//   Map<String, dynamic>? get _mainTrailer {
//     if (_videos.isEmpty) return null;
    
//     final trailer = _videos.firstWhere(
//       (v) => (v['type'] == 'Trailer' && v['site'] == 'YouTube'),
//       orElse: () => _videos.firstWhere(
//         (v) => v['site'] == 'YouTube',
//         orElse: () => {},
//       ),
//     );
    
//     return trailer.isEmpty ? null : trailer;
//   }

//   // Widget สำหรับแสดง Watch Providers
//   Widget _buildWatchProviders() {
//     // ใช้ TH สำหรับประเทศไทย หรือ US สำหรับอเมริกา
//     final countryCode = widget.language.contains('th') ? 'TH' : 'US';
//     final providers = _watchProviders[countryCode];
    
//     if (providers == null) {
//       return const SizedBox.shrink();
//     }

//     final flatrate = providers['flatrate'] as List<dynamic>?;
//     final rent = providers['rent'] as List<dynamic>?;
//     final buy = providers['buy'] as List<dynamic>?;

//     if (flatrate == null && rent == null && buy == null) {
//       return const SizedBox.shrink();
//     }

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Where to Watch',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
        
//         if (flatrate != null && flatrate.isNotEmpty) ...[
//           Text(
//             'Stream',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: flatrate.length,
//               itemBuilder: (context, index) {
//                 final provider = flatrate[index];
//                 final logoPath = provider['logo_path'] as String?;
//                 final providerName = provider['provider_name'] as String;
                
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: logoPath != null
//                         ? Image.network(
//                             widget.tmdb.imageUrl(logoPath, size: 'w92'),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                           )
//                         : const SizedBox(width: 50, height: 50),
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 12),
//         ],

//         if (rent != null && rent.isNotEmpty) ...[
//           Text(
//             'Rent',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: rent.length,
//               itemBuilder: (context, index) {
//                 final provider = rent[index];
//                 final logoPath = provider['logo_path'] as String?;
                
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: logoPath != null
//                         ? Image.network(
//                             widget.tmdb.imageUrl(logoPath, size: 'w92'),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                           )
//                         : const SizedBox(width: 50, height: 50),
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 12),
//         ],

//         if (buy != null && buy.isNotEmpty) ...[
//           Text(
//             'Buy',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.8),
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: buy.length,
//               itemBuilder: (context, index) {
//                 final provider = buy[index];
//                 final logoPath = provider['logo_path'] as String?;
                
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: logoPath != null
//                         ? Image.network(
//                             widget.tmdb.imageUrl(logoPath, size: 'w92'),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                           )
//                         : const SizedBox(width: 50, height: 50),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
        
//         const SizedBox(height: 24),
//       ],
//     );
//   }

//   // Widget สำหรับแสดง Cast
//   Widget _buildCast() {
//     if (_cast.isEmpty) return const SizedBox.shrink();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Top Cast',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         SizedBox(
//           height: 220,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: _cast.length > 10 ? 10 : _cast.length,
//             itemBuilder: (context, index) {
//               final actor = _cast[index];
//               final profilePath = actor['profile_path'] as String?;
//               final name = actor['name'] as String? ?? 'Unknown';
//               final character = actor['character'] as String? ?? '';
              
//               return Container(
//                 width: 120,
//                 margin: const EdgeInsets.only(right: 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: profilePath != null
//                           ? Image.network(
//                               widget.tmdb.imageUrl(profilePath, size: 'w185'),
//                               width: 120,
//                               height: 140,
//                               fit: BoxFit.cover,
//                             )
//                           : Container(
//                               width: 120,
//                               height: 140,
//                               color: const Color(0xFF1E1E1E),
//                               child: const Icon(
//                                 Icons.person,
//                                 color: Colors.white54,
//                                 size: 50,
//                               ),
//                             ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     if (character.isNotEmpty)
//                       Flexible(
//                         child: Text(
//                           character,
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.6),
//                             fontSize: 11,
//                           ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 24),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loading) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: const Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (_error.isNotEmpty) {
//       return Scaffold(
//         backgroundColor: const Color(0xFF121212),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.white),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error: $_error',
//                 style: const TextStyle(color: Colors.white),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     final movie = _details!;
//     final backdropPath = movie['backdrop_path'] ?? movie['poster_path'];
//     final posterPath = movie['poster_path'];
//     final title = movie['title'] ?? movie['name'] ?? 'Unknown';
//     final overview = movie['overview'] ?? 'No description available.';
//     final releaseDate = movie['release_date'] ?? movie['first_air_date'] ?? '';
//     final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
//     final runtime = movie['runtime'] ?? 0;
//     final genres = (movie['genres'] as List<dynamic>?)
//         ?.map((g) => g['name'] as String)
//         .join(', ') ?? '';

//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: CustomScrollView(
//         slivers: [
//           // App Bar with Backdrop
//           SliverAppBar(
//             expandedHeight: 300,
//             pinned: true,
//             backgroundColor: const Color(0xFF121212),
//             leading: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(0.5),
//                   shape: BoxShape.circle,
//                 ),
//                 child: IconButton(
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   onPressed: () => Navigator.pop(context),
//                   padding: EdgeInsets.zero,
//                 ),
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   if (backdropPath != null)
//                     Image.network(
//                       widget.tmdb.imageUrl(backdropPath, size: 'original'),
//                       fit: BoxFit.cover,
//                     ),
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           const Color(0xFF121212).withOpacity(0.7),
//                           const Color(0xFF121212),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // ปุ่ม Play Trailer
//                   if (_mainTrailer != null)
//                     Center(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.5),
//                           shape: BoxShape.circle,
//                         ),
//                         child: IconButton(
//                           icon: const Icon(
//                             Icons.play_circle_fill,
//                             size: 80,
//                             color: Colors.white,
//                           ),
//                           onPressed: () => _playVideo(_mainTrailer!),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           // Content
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Movie Info Row
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Poster
//                       if (posterPath != null)
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: Image.network(
//                             widget.tmdb.imageUrl(posterPath, size: 'w342'),
//                             width: 120,
//                             height: 180,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       const SizedBox(width: 16),
                      
//                       // Title and Info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               title,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Rating
//                             Row(
//                               children: [
//                                 const Icon(Icons.star, color: Colors.amber, size: 20),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   rating,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
                            
//                             // Release Date & Runtime
//                             Text(
//                               releaseDate.isNotEmpty ? releaseDate.substring(0, 4) : '',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.7),
//                                 fontSize: 14,
//                               ),
//                             ),
//                             if (runtime > 0)
//                               Text(
//                                 '${runtime} min',
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.7),
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             const SizedBox(height: 8),
                            
//                             // Genres
//                             if (genres.isNotEmpty)
//                               Text(
//                                 genres,
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.6),
//                                   fontSize: 12,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   const SizedBox(height: 24),

//                   // Watch Providers Section
//                   _buildWatchProviders(),

//                   // Videos Section
//                   if (_videos.isNotEmpty) ...[
//                     const Text(
//                       'Trailers & Videos',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     SizedBox(
//                       height: 120,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: _videos.length > 5 ? 5 : _videos.length,
//                         itemBuilder: (context, index) {
//                           final video = _videos[index];
//                           final videoKey = video['key'] as String;
//                           final videoName = video['name'] as String;
//                           final videoType = video['type'] as String;
                          
//                           return GestureDetector(
//                             onTap: () => _playVideo(video),
//                             child: Container(
//                               width: 200,
//                               margin: const EdgeInsets.only(right: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: const Color(0xFF1E1E1E),
//                               ),
//                               child: Stack(
//                                 children: [
//                                   // Thumbnail
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(8),
//                                     child: Image.network(
//                                       'https://img.youtube.com/vi/$videoKey/hqdefault.jpg',
//                                       width: 200,
//                                       height: 120,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   // Play Icon
//                                   Center(
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: Colors.black.withOpacity(0.6),
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: const Icon(
//                                         Icons.play_arrow,
//                                         color: Colors.white,
//                                         size: 30,
//                                       ),
//                                     ),
//                                   ),
//                                   // Type Badge
//                                   Positioned(
//                                     top: 8,
//                                     right: 8,
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 8,
//                                         vertical: 4,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: Colors.red,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: Text(
//                                         videoType,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   // Title
//                                   Positioned(
//                                     bottom: 0,
//                                     left: 0,
//                                     right: 0,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         borderRadius: const BorderRadius.only(
//                                           bottomLeft: Radius.circular(8),
//                                           bottomRight: Radius.circular(8),
//                                         ),
//                                         gradient: LinearGradient(
//                                           begin: Alignment.topCenter,
//                                           end: Alignment.bottomCenter,
//                                           colors: [
//                                             Colors.transparent,
//                                             Colors.black.withOpacity(0.8),
//                                           ],
//                                         ),
//                                       ),
//                                       child: Text(
//                                         videoName,
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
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
//                     const SizedBox(height: 24),
//                   ],

//                   // Cast Section
//                   _buildCast(),

//                   // Overview
//                   const Text(
//                     'Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     overview,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 14,
//                       height: 1.5,
//                     ),
//                   ),
                  
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }









import 'package:flutter/material.dart';
import 'package:ggez2/Screen/video_player_page.dart';
import 'package:ggez2/services/tmdb_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class MovieDetailPage extends StatefulWidget {
  final int movieId;
  final TmdbService tmdb;
  final String language;

  const MovieDetailPage({
    super.key,
    required this.movieId,
    required this.tmdb,
    this.language = 'en-US',
  });

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  bool _loading = true;
  String _error = '';
  Map<String, dynamic>? _details;
  List<dynamic> _videos = [];
  List<dynamic> _cast = [];
  Map<String, dynamic> _watchProviders = {};
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadDetails();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList('favorite_movies') ?? [];
    
    setState(() {
      _isFavorite = favoritesJson.any((json) {
        final movie = jsonDecode(json);
        return movie['id'] == widget.movieId;
      });
    });
  }

  Future<void> _toggleFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList('favorite_movies') ?? [];
    
    if (_isFavorite) {
      // Remove from favorites
      favoritesJson.removeWhere((json) {
        final movie = jsonDecode(json);
        return movie['id'] == widget.movieId;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Removed from favorites'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      // Add to favorites
      final favoriteMovie = {
        'id': widget.movieId,
        'title': _details?['title'] ?? _details?['name'] ?? 'Unknown',
        'poster_path': _details?['poster_path'],
        'vote_average': _details?['vote_average'],
        'release_date': _details?['release_date'] ?? _details?['first_air_date'],
        'overview': _details?['overview'],
      };
      
      favoritesJson.add(jsonEncode(favoriteMovie));
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Added to favorites'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
    }
    
    await prefs.setStringList('favorite_movies', favoritesJson);
    
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  Future<void> _loadDetails() async {
    try {
      // ดึงข้อมูลหนัง
      final details = await widget.tmdb.getMovieDetails(
        widget.movieId,
        language: widget.language,
      );
      
      // ดึงวิดีโอ
      final videos = await widget.tmdb.getMovieVideos(
        widget.movieId,
        language: widget.language,
      );

      // ดึงนักแสดง
      final cast = await widget.tmdb.getMovieCast(
        widget.movieId,
        language: widget.language,
      );

      // ดึงแพลตฟอร์มที่ดูได้
      final watchProviders = await widget.tmdb.getMovieWatchProviders(
        widget.movieId,
      );

      setState(() {
        _details = details;
        _videos = videos;
        _cast = cast;
        _watchProviders = watchProviders;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _playVideo(Map<String, dynamic> video) {
    final key = video['key'] as String;
    final name = video['name'] as String;
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerPage(
          videoKey: key,
          videoTitle: name,
        ),
      ),
    );
  }

  Map<String, dynamic>? get _mainTrailer {
    if (_videos.isEmpty) return null;
    
    final trailer = _videos.firstWhere(
      (v) => (v['type'] == 'Trailer' && v['site'] == 'YouTube'),
      orElse: () => _videos.firstWhere(
        (v) => v['site'] == 'YouTube',
        orElse: () => {},
      ),
    );
    
    return trailer.isEmpty ? null : trailer;
  }

  // Widget สำหรับแสดง Watch Providers
  Widget _buildWatchProviders() {
    // ใช้ TH สำหรับประเทศไทย หรือ US สำหรับอเมริกา
    final countryCode = widget.language.contains('th') ? 'TH' : 'US';
    final providers = _watchProviders[countryCode];
    
    if (providers == null) {
      return const SizedBox.shrink();
    }

    final flatrate = providers['flatrate'] as List<dynamic>?;
    final rent = providers['rent'] as List<dynamic>?;
    final buy = providers['buy'] as List<dynamic>?;

    if (flatrate == null && rent == null && buy == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Where to Watch',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        
        if (flatrate != null && flatrate.isNotEmpty) ...[
          Text(
            'Stream',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: flatrate.length,
              itemBuilder: (context, index) {
                final provider = flatrate[index];
                final logoPath = provider['logo_path'] as String?;
                final providerName = provider['provider_name'] as String;
                
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: logoPath != null
                        ? Image.network(
                            widget.tmdb.imageUrl(logoPath, size: 'w92'),
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          )
                        : const SizedBox(width: 50, height: 50),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
        ],

        if (rent != null && rent.isNotEmpty) ...[
          Text(
            'Rent',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: rent.length,
              itemBuilder: (context, index) {
                final provider = rent[index];
                final logoPath = provider['logo_path'] as String?;
                
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: logoPath != null
                        ? Image.network(
                            widget.tmdb.imageUrl(logoPath, size: 'w92'),
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          )
                        : const SizedBox(width: 50, height: 50),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
        ],

        if (buy != null && buy.isNotEmpty) ...[
          Text(
            'Buy',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: buy.length,
              itemBuilder: (context, index) {
                final provider = buy[index];
                final logoPath = provider['logo_path'] as String?;
                
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: logoPath != null
                        ? Image.network(
                            widget.tmdb.imageUrl(logoPath, size: 'w92'),
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          )
                        : const SizedBox(width: 50, height: 50),
                  ),
                );
              },
            ),
          ),
        ],
        
        const SizedBox(height: 24),
      ],
    );
  }

  // Widget สำหรับแสดง Cast
  Widget _buildCast() {
    if (_cast.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Top Cast',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _cast.length > 10 ? 10 : _cast.length,
            itemBuilder: (context, index) {
              final actor = _cast[index];
              final profilePath = actor['profile_path'] as String?;
              final name = actor['name'] as String? ?? 'Unknown';
              final character = actor['character'] as String? ?? '';
              
              return Container(
                width: 120,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: profilePath != null
                          ? Image.network(
                              widget.tmdb.imageUrl(profilePath, size: 'w185'),
                              width: 120,
                              height: 140,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 120,
                              height: 140,
                              color: const Color(0xFF1E1E1E),
                              child: const Icon(
                                Icons.person,
                                color: Colors.white54,
                                size: 50,
                              ),
                            ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (character.isNotEmpty)
                      Flexible(
                        child: Text(
                          character,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 11,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        backgroundColor: const Color(0xFF121212),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error.isNotEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF121212),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Error: $_error',
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    final movie = _details!;
    final backdropPath = movie['backdrop_path'] ?? movie['poster_path'];
    final posterPath = movie['poster_path'];
    final title = movie['title'] ?? movie['name'] ?? 'Unknown';
    final overview = movie['overview'] ?? 'No description available.';
    final releaseDate = movie['release_date'] ?? movie['first_air_date'] ?? '';
    final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
    final runtime = movie['runtime'] ?? 0;
    final genres = (movie['genres'] as List<dynamic>?)
        ?.map((g) => g['name'] as String)
        .join(', ') ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: CustomScrollView(
        slivers: [
          // App Bar with Backdrop
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF121212),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: _isFavorite ? Colors.red : Colors.white,
                    ),
                    onPressed: _toggleFavorite,
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (backdropPath != null)
                    Image.network(
                      widget.tmdb.imageUrl(backdropPath, size: 'original'),
                      fit: BoxFit.cover,
                    ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF121212).withOpacity(0.7),
                          const Color(0xFF121212),
                        ],
                      ),
                    ),
                  ),
                  // ปุ่ม Play Trailer
                  if (_mainTrailer != null)
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.play_circle_fill,
                            size: 80,
                            color: Colors.white,
                          ),
                          onPressed: () => _playVideo(_mainTrailer!),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Movie Info Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Poster
                      if (posterPath != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            widget.tmdb.imageUrl(posterPath, size: 'w342'),
                            width: 120,
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        ),
                      const SizedBox(width: 16),
                      
                      // Title and Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            
                            // Rating
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 20),
                                const SizedBox(width: 4),
                                Text(
                                  rating,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            
                            // Release Date & Runtime
                            Text(
                              releaseDate.isNotEmpty ? releaseDate.substring(0, 4) : '',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                            if (runtime > 0)
                              Text(
                                '${runtime} min',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 14,
                                ),
                              ),
                            const SizedBox(height: 8),
                            
                            // Genres
                            if (genres.isNotEmpty)
                              Text(
                                genres,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 12,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),

                  // Watch Providers Section
                  _buildWatchProviders(),

                  // Videos Section
                  if (_videos.isNotEmpty) ...[
                    const Text(
                      'Trailers & Videos',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _videos.length > 5 ? 5 : _videos.length,
                        itemBuilder: (context, index) {
                          final video = _videos[index];
                          final videoKey = video['key'] as String;
                          final videoName = video['name'] as String;
                          final videoType = video['type'] as String;
                          
                          return GestureDetector(
                            onTap: () => _playVideo(video),
                            child: Container(
                              width: 200,
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: const Color(0xFF1E1E1E),
                              ),
                              child: Stack(
                                children: [
                                  // Thumbnail
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      'https://img.youtube.com/vi/$videoKey/hqdefault.jpg',
                                      width: 200,
                                      height: 120,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  // Play Icon
                                  Center(
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.6),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.play_arrow,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                  // Type Badge
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        videoType,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Title
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                          bottomLeft: Radius.circular(8),
                                          bottomRight: Radius.circular(8),
                                        ),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withOpacity(0.8),
                                          ],
                                        ),
                                      ),
                                      child: Text(
                                        videoName,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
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
                    const SizedBox(height: 24),
                  ],

                  // Cast Section
                  _buildCast(),

                  // Overview
                  const Text(
                    'Overview',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    overview,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}