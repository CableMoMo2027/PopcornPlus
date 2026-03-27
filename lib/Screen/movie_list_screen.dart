// import 'package:flutter/material.dart';
// import 'package:ggez2/Screen/movie_detail_page.dart';
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieListPage extends StatefulWidget {
//   final String title;
//   final String categoryType; // 'popular' หรือ 'upcoming'
//   final TmdbService tmdb;

//   const MovieListPage({
//     super.key,
//     required this.title,
//     required this.categoryType,
//     required this.tmdb,
//   });

//   @override
//   State<MovieListPage> createState() => _MovieListPageState();
// }

// class _MovieListPageState extends State<MovieListPage> {
//   final ScrollController _scrollController = ScrollController();
  
//   List<dynamic> _movies = [];
//   bool _loading = true;
//   bool _loadingMore = false;
//   int _currentPage = 1;
//   int _totalPages = 1;
//   String _error = "";

//   @override
//   void initState() {
//     super.initState();
//     _loadMovies();
//     _scrollController.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
//       if (!_loadingMore && _currentPage < _totalPages) {
//         _loadMoreMovies();
//       }
//     }
//   }

//   Future<void> _loadMovies() async {
//     try {
//       final response = widget.categoryType == 'popular'
//           ? await widget.tmdb.getPopularMovies(language: 'en-US', page: 1)
//           : await widget.tmdb.getUpcomingMovies(language: 'en-US', page: 1);

//       setState(() {
//         _movies = response;
//         _loading = false;
//         _currentPage = 1;
//         _totalPages = 10; // จำกัดไว้ที่ 10 หน้า
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   Future<void> _loadMoreMovies() async {
//     if (_loadingMore) return;

//     setState(() {
//       _loadingMore = true;
//     });

//     try {
//       final nextPage = _currentPage + 1;
//       final response = widget.categoryType == 'popular'
//           ? await widget.tmdb.getPopularMovies(language: 'en-US', page: nextPage)
//           : await widget.tmdb.getUpcomingMovies(language: 'en-US', page: nextPage);

//       setState(() {
//         _movies.addAll(response);
//         _currentPage = nextPage;
//         _loadingMore = false;
//       });
//     } catch (e) {
//       setState(() {
//         _loadingMore = false;
//       });
//     }
//   }

//   void _openMovieDetails(int movieId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieDetailPage(
//           movieId: movieId,
//           tmdb: widget.tmdb,
//           language: 'en-US',
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A1A),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           widget.title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(
//             height: 1,
//             color: Colors.white.withOpacity(0.1),
//           ),
//         ),
//       ),
//       body: _loading
//           ? const Center(child: CircularProgressIndicator())
//           : _error.isNotEmpty
//               ? _buildError()
//               : Column(
//                   children: [
//                     // Header with movie count
//                     Container(
//                       padding: const EdgeInsets.all(16),
//                       color: const Color(0xFF1A1A1A),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             '${_movies.length} Movies',
//                             style: TextStyle(
//                               color: Colors.white.withOpacity(0.8),
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                           Text(
//                             'Page $_currentPage of $_totalPages',
//                             style: TextStyle(
//                               color: Colors.white.withOpacity(0.6),
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Movie Grid
//                     Expanded(
//                       child: GridView.builder(
//                         controller: _scrollController,
//                         padding: const EdgeInsets.all(16),
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           childAspectRatio: 0.65,
//                           crossAxisSpacing: 12,
//                           mainAxisSpacing: 16,
//                         ),
//                         itemCount: _movies.length + (_loadingMore ? 2 : 0),
//                         itemBuilder: (context, index) {
//                           if (index >= _movies.length) {
//                             return _buildLoadingCard();
//                           }

//                           final movie = _movies[index];
//                           final posterPath = movie['poster_path'] ?? movie['backdrop_path'];
//                           final imageUrl = widget.tmdb.imageUrl(posterPath, size: 'w500');
//                           final title = (movie['title'] ?? movie['name'] ?? '-') as String;
//                           final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
//                           final releaseDate = (movie['release_date'] ?? '') as String;
//                           final id = movie['id'] as int;

//                           return _buildMovieCard(
//                             imageUrl: imageUrl,
//                             title: title,
//                             rating: rating,
//                             releaseDate: releaseDate,
//                             movieId: id,
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//     );
//   }

//   Widget _buildMovieCard({
//     required String imageUrl,
//     required String title,
//     required String rating,
//     required String releaseDate,
//     required int movieId,
//   }) {
//     return InkWell(
//       onTap: () => _openMovieDetails(movieId),
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: const Color(0xFF1A1A1A),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Poster Image
//             Expanded(
//               flex: 5,
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                   image: imageUrl.isNotEmpty
//                       ? DecorationImage(
//                           image: NetworkImage(imageUrl),
//                           fit: BoxFit.cover,
//                         )
//                       : null,
//                   color: const Color(0xFF2A2A2A),
//                 ),
//                 child: Stack(
//                   children: [
//                     // Gradient overlay
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.7),
//                           ],
//                         ),
//                       ),
//                     ),
//                     // Play icon
//                     const Center(
//                       child: Icon(
//                         Icons.play_circle_outline,
//                         color: Colors.white,
//                         size: 50,
//                       ),
//                     ),
//                     // Rating badge
//                     Positioned(
//                       top: 8,
//                       right: 8,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.7),
//                           borderRadius: BorderRadius.circular(6),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(Icons.star, color: Colors.amber, size: 12),
//                             const SizedBox(width: 4),
//                             Text(
//                               rating,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Movie Info
//             Expanded(
//               flex: 2,
//               child: Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 13,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     if (releaseDate.isNotEmpty)
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_today,
//                             size: 10,
//                             color: Colors.white.withOpacity(0.6),
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             releaseDate.substring(0, releaseDate.length >= 4 ? 4 : releaseDate.length),
//                             style: TextStyle(
//                               color: Colors.white.withOpacity(0.6),
//                               fontSize: 11,
//                             ),
//                           ),
//                         ],
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLoadingCard() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: const Color(0xFF1A1A1A),
//       ),
//       child: const Center(
//         child: CircularProgressIndicator(),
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
// import 'package:ggez2/services/tmdb_service.dart';

// class MovieListPage extends StatefulWidget {
//   final String title;
//   final String categoryType; // 'popular' หรือ 'upcoming'
//   final TmdbService tmdb;

//   const MovieListPage({
//     super.key,
//     required this.title,
//     required this.categoryType,
//     required this.tmdb,
//   });

//   @override
//   State<MovieListPage> createState() => _MovieListPageState();
// }

// class _MovieListPageState extends State<MovieListPage> {
//   final ScrollController _scrollController = ScrollController();
  
//   List<dynamic> _movies = [];
//   bool _loading = true;
//   bool _loadingMore = false;
//   int _currentPage = 1;
//   int _totalPages = 1;
//   String _error = "";

//   @override
//   void initState() {
//     super.initState();
//     _loadMovies();
//     _scrollController.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
//       if (!_loadingMore && _currentPage < _totalPages) {
//         _loadMoreMovies();
//       }
//     }
//   }

//   Future<void> _loadMovies() async {
//     try {
//       final response = widget.categoryType == 'popular'
//           ? await widget.tmdb.getPopularMovies(language: 'en-US', page: 1)
//           : await widget.tmdb.getUpcomingMovies(language: 'en-US', page: 1);

//       setState(() {
//         _movies = response;
//         _loading = false;
//         _currentPage = 1;
//         _totalPages = 10; // จำกัดไว้ที่ 10 หน้า
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _loading = false;
//       });
//     }
//   }

//   Future<void> _loadMoreMovies() async {
//     if (_loadingMore) return;

//     setState(() {
//       _loadingMore = true;
//     });

//     try {
//       final nextPage = _currentPage + 1;
//       final response = widget.categoryType == 'popular'
//           ? await widget.tmdb.getPopularMovies(language: 'en-US', page: nextPage)
//           : await widget.tmdb.getUpcomingMovies(language: 'en-US', page: nextPage);

//       setState(() {
//         _movies.addAll(response);
//         _currentPage = nextPage;
//         _loadingMore = false;
//       });
//     } catch (e) {
//       setState(() {
//         _loadingMore = false;
//       });
//     }
//   }

//   void _openMovieDetails(int movieId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => MovieDetailPage(
//           movieId: movieId,
//           tmdb: widget.tmdb,
//           language: 'en-US',
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A1A),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           widget.title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(1),
//           child: Container(
//             height: 1,
//             color: Colors.white.withOpacity(0.1),
//           ),
//         ),
//       ),
//       body: _loading
//           ? const Center(child: CircularProgressIndicator())
//           : _error.isNotEmpty
//               ? _buildError()
//               : Column(
//                   children: [
//                     // Header with movie count
//                     Container(
//                       padding: const EdgeInsets.all(16),
//                       color: const Color(0xFF1A1A1A),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             '${_movies.length} Movies',
//                             style: TextStyle(
//                               color: Colors.white.withOpacity(0.8),
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                           Text(
//                             'Page $_currentPage of $_totalPages',
//                             style: TextStyle(
//                               color: Colors.white.withOpacity(0.6),
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Movie Grid
//                     Expanded(
//                       child: GridView.builder(
//                         controller: _scrollController,
//                         padding: const EdgeInsets.all(16),
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 3,
//                           childAspectRatio: 0.58,
//                           crossAxisSpacing: 12,
//                           mainAxisSpacing: 16,
//                         ),
//                         itemCount: _movies.length + (_loadingMore ? 2 : 0),
//                         itemBuilder: (context, index) {
//                           if (index >= _movies.length) {
//                             return _buildLoadingCard();
//                           }

//                           final movie = _movies[index];
//                           final posterPath = movie['poster_path'] ?? movie['backdrop_path'];
//                           final imageUrl = widget.tmdb.imageUrl(posterPath, size: 'w500');
//                           final title = (movie['title'] ?? movie['name'] ?? '-') as String;
//                           final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
//                           final releaseDate = (movie['release_date'] ?? '') as String;
//                           final id = movie['id'] as int;

//                           return _buildMovieCard(
//                             imageUrl: imageUrl,
//                             title: title,
//                             rating: rating,
//                             releaseDate: releaseDate,
//                             movieId: id,
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//     );
//   }

//   Widget _buildMovieCard({
//     required String imageUrl,
//     required String title,
//     required String rating,
//     required String releaseDate,
//     required int movieId,
//   }) {
//     return InkWell(
//       onTap: () => _openMovieDetails(movieId),
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: const Color(0xFF1A1A1A),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Poster Image
//             Expanded(
//               flex: 5,
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                   image: imageUrl.isNotEmpty
//                       ? DecorationImage(
//                           image: NetworkImage(imageUrl),
//                           fit: BoxFit.cover,
//                         )
//                       : null,
//                   color: const Color(0xFF2A2A2A),
//                 ),
//                 child: Stack(
//                   children: [
//                     // Gradient overlay
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.6),
//                           ],
//                         ),
//                       ),
//                     ),
//                     // Rating badge
//                     if (releaseDate.isNotEmpty)
//                       Positioned(
//                         top: 8,
//                         right: 8,
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(
//                             color: Colors.red,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: Text(
//                             releaseDate.substring(0, releaseDate.length >= 7 ? 7 : releaseDate.length),
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 10,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),

//             // Movie Info
//             Expanded(
//               flex: 2,
//               child: Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLoadingCard() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: const Color(0xFF1A1A1A),
//       ),
//       child: const Center(
//         child: CircularProgressIndicator(),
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
import 'package:ggez2/services/tmdb_service.dart';

class MovieListPage extends StatefulWidget {
  final String title;
  final String categoryType; // 'popular' หรือ 'upcoming'
  final TmdbService tmdb;

  const MovieListPage({
    super.key,
    required this.title,
    required this.categoryType,
    required this.tmdb,
  });

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  final ScrollController _scrollController = ScrollController();
  
  List<dynamic> _movies = [];
  bool _loading = true;
  bool _loadingMore = false;
  int _currentPage = 1;
  int _totalPages = 1;
  String _error = "";

  @override
  void initState() {
    super.initState();
    _loadMovies();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      if (!_loadingMore && _currentPage < _totalPages) {
        _loadMoreMovies();
      }
    }
  }

  Future<void> _loadMovies() async {
    try {
      final response = widget.categoryType == 'popular'
          ? await widget.tmdb.getPopularMovies(language: 'en-US', page: 1)
          : await widget.tmdb.getUpcomingMovies(language: 'en-US', page: 1);

      setState(() {
        _movies = response;
        _loading = false;
        _currentPage = 1;
        _totalPages = 10; // จำกัดไว้ที่ 10 หน้า
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _loadMoreMovies() async {
    if (_loadingMore) return;

    setState(() {
      _loadingMore = true;
    });

    try {
      final nextPage = _currentPage + 1;
      final response = widget.categoryType == 'popular'
          ? await widget.tmdb.getPopularMovies(language: 'en-US', page: nextPage)
          : await widget.tmdb.getUpcomingMovies(language: 'en-US', page: nextPage);

      setState(() {
        _movies.addAll(response);
        _currentPage = nextPage;
        _loadingMore = false;
      });
    } catch (e) {
      setState(() {
        _loadingMore = false;
      });
    }
  }

  void _openMovieDetails(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailPage(
          movieId: movieId,
          tmdb: widget.tmdb,
          language: 'en-US',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.white.withOpacity(0.1),
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
              ? _buildError()
              : Column(
                  children: [
                    // Header with movie count
                    Container(
                      padding: const EdgeInsets.all(16),
                      color: const Color(0xFF1A1A1A),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${_movies.length} Movies',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Page $_currentPage of $_totalPages',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Movie Grid
                    Expanded(
                      child: GridView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: _movies.length + (_loadingMore ? 2 : 0),
                        itemBuilder: (context, index) {
                          if (index >= _movies.length) {
                            return _buildLoadingCard();
                          }

                          final movie = _movies[index];
                          final posterPath = movie['poster_path'] ?? movie['backdrop_path'];
                          final imageUrl = widget.tmdb.imageUrl(posterPath, size: 'w500');
                          final title = (movie['title'] ?? movie['name'] ?? '-') as String;
                          final rating = (movie['vote_average'] ?? 0.0).toStringAsFixed(1);
                          final releaseDate = (movie['release_date'] ?? '') as String;
                          final id = movie['id'] as int;

                          return _buildMovieCard(
                            imageUrl: imageUrl,
                            title: title,
                            rating: rating,
                            releaseDate: releaseDate,
                            movieId: id,
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }

  Widget _buildMovieCard({
    required String imageUrl,
    required String title,
    required String rating,
    required String releaseDate,
    required int movieId,
  }) {
    return InkWell(
      onTap: () => _openMovieDetails(movieId),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFF1A1A1A),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster Image
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  image: imageUrl.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
                  color: const Color(0xFF2A2A2A),
                ),
                child: Stack(
                  children: [
                    // Gradient overlay
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                    // Rating badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 12),
                            const SizedBox(width: 4),
                            Text(
                              rating,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Movie Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (releaseDate.isNotEmpty)
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 10,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            releaseDate.substring(0, releaseDate.length >= 4 ? 4 : releaseDate.length),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF1A1A1A),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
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
            const SizedBox(height: 12),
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