// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class TmdbService {
//   final String apiKey;
//   final String baseUrl = 'https://api.themoviedb.org/3';
//   final String imageBaseUrl = 'https://image.tmdb.org/t/p';

//   TmdbService({required this.apiKey});

//   // ✅ ดึงรายการหนังยอดนิยม
//   Future<List<dynamic>> getPopularMovies({String language = 'en-US', int page = 1}) async {
//     final url = Uri.parse('$baseUrl/movie/popular?api_key=$apiKey&language=$language&page=$page');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['results'] as List<dynamic>;
//     } else {
//       throw Exception('Failed to load popular movies: ${response.statusCode}');
//     }
//   }

//   // ✅ ดึงรายการหนังที่กำลังจะเข้าฉาย
//   Future<List<dynamic>> getUpcomingMovies({String language = 'en-US', int page = 1}) async {
//     final url = Uri.parse('$baseUrl/movie/upcoming?api_key=$apiKey&language=$language&page=$page');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['results'] as List<dynamic>;
//     } else {
//       throw Exception('Failed to load upcoming movies: ${response.statusCode}');
//     }
//   }

//   // ค้นหาหนังด้วยคีย์เวิร์ด
//   Future<List<dynamic>> searchMovies(String query, {String language = 'en-US', int page = 1}) async {
//     final url = Uri.parse('$baseUrl/search/movie?api_key=$apiKey&query=${Uri.encodeComponent(query)}&language=$language&page=$page');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['results'] as List<dynamic>;
//     } else {
//       throw Exception('Failed to search movies: ${response.statusCode}');
//     }
//   }

//   // ดึงรายละเอียดหนัง
//   Future<Map<String, dynamic>> getMovieDetails(int movieId, {String language = 'en-US'}) async {
//     final url = Uri.parse('$baseUrl/movie/$movieId?api_key=$apiKey&language=$language');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body) as Map<String, dynamic>;
//     } else {
//       throw Exception('Failed to load movie details: ${response.statusCode}');
//     }
//   }

//   // ✅ ดึงวิดีโอ (Trailers, Teasers, Clips)
//   Future<List<dynamic>> getMovieVideos(int movieId, {String language = 'en-US'}) async {
//     final url = Uri.parse('$baseUrl/movie/$movieId/videos?api_key=$apiKey&language=$language');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final videos = data['results'] as List<dynamic>;
      
//       // กรองเฉพาะวิดีโอจาก YouTube
//       return videos.where((v) => v['site'] == 'YouTube').toList();
//     } else {
//       throw Exception('Failed to load movie videos: ${response.statusCode}');
//     }
//   }

//   // ✅ ดึงข้อมูลแพลตฟอร์มที่ดูหนังได้ (Watch Providers)
//   Future<Map<String, dynamic>> getMovieWatchProviders(int movieId) async {
//     final url = Uri.parse('$baseUrl/movie/$movieId/watch/providers?api_key=$apiKey');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['results'] as Map<String, dynamic>;
//     } else {
//       throw Exception('Failed to load watch providers: ${response.statusCode}');
//     }
//   }

//   Future<List<dynamic>> getMovieCast(
//   int movieId, {
//   String language = 'en-US',
// }) async {
//   final url = Uri.parse(
//     '$baseUrl/movie/$movieId/credits?api_key=$apiKey&language=$language',
//   );
//   final response = await http.get(url);
  
//   if (response.statusCode == 200) {
//     final data = json.decode(response.body);
//     return data['cast'] ?? [];
//   } else {
//     throw Exception('Failed to load cast');
//   }
// }
//   // ✅ ดึงข้อมูลผู้กำกับและทีมงาน (Crew)
//   Future<List<dynamic>> getMovieCrew(int movieId, {String language = 'en-US'}) async {
//     final url = Uri.parse('$baseUrl/movie/$movieId/credits?api_key=$apiKey&language=$language');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['crew'] as List<dynamic>;
//     } else {
//       throw Exception('Failed to load movie crew: ${response.statusCode}');
//     }
//   }

//   // สร้าง URL รูปภาพ
//   String imageUrl(String? path, {String size = 'w500'}) {
//     if (path == null || path.isEmpty) return '';
//     return '$imageBaseUrl/$size$path';
//   }

//   // ✅ Helper: ดึงแพลตฟอร์มสำหรับประเทศไทย
//   Future<Map<String, List<dynamic>>> getThailandWatchProviders(int movieId) async {
//     final providers = await getMovieWatchProviders(movieId);
//     final thData = providers['TH'] as Map<String, dynamic>?;
    
//     if (thData == null) {
//       return {
//         'flatrate': [], // Streaming
//         'rent': [],     // เช่า
//         'buy': [],      // ซื้อ
//       };
//     }

//     return {
//       'flatrate': thData['flatrate'] as List<dynamic>? ?? [],
//       'rent': thData['rent'] as List<dynamic>? ?? [],
//       'buy': thData['buy'] as List<dynamic>? ?? [],
//     };
//   }
// }







import 'dart:convert';
import 'package:http/http.dart' as http;

class TmdbService {
  final String apiKey;
  final String baseUrl = 'https://api.themoviedb.org/3';
  final String imageBaseUrl = 'https://image.tmdb.org/t/p';

  // Cache สำหรับเก็บข้อมูลชั่วคราว
  final Map<String, dynamic> _cache = {};
  final Duration _cacheDuration = const Duration(minutes: 10);

  TmdbService({required this.apiKey});

  // =============== MOVIES ===============

  /// ดึงหนังยอดนิยม
  Future<List<dynamic>> getPopularMovies({
    String language = 'en-US',
    int page = 1,
  }) async {
    return _fetchWithCache(
      'popular_$language\_$page',
      '$baseUrl/movie/popular?api_key=$apiKey&language=$language&page=$page',
    );
  }

  /// ดึงหนังที่กำลังจะเข้าฉาย
  Future<List<dynamic>> getUpcomingMovies({
    String language = 'en-US',
    int page = 1,
  }) async {
    return _fetchWithCache(
      'upcoming_$language\_$page',
      '$baseUrl/movie/upcoming?api_key=$apiKey&language=$language&page=$page',
    );
  }

  /// ค้นหาหนังด้วยคีย์เวิร์ด
  Future<List<dynamic>> searchMovies(
    String query, {
    String language = 'en-US',
    int page = 1,
  }) async {
    if (query.trim().isEmpty) return [];

    try {
      final url = Uri.parse(
        '$baseUrl/search/movie?api_key=$apiKey&query=${Uri.encodeComponent(query)}&language=$language&page=$page',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['results'] as List<dynamic>?) ?? [];
      } else {
        throw Exception('Search failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching movies: $e');
    }
  }

  /// ดึงรายละเอียดหนังตาม ID
  Future<Map<String, dynamic>> getMovieDetails(
    int movieId, {
    String language = 'en-US',
  }) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId?api_key=$apiKey&language=$language',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to load details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching movie details: $e');
    }
  }

  // =============== CAST & CREW ===============

  /// ดึงข้อมูลนักแสดง
  Future<List<dynamic>> getMovieCast(
    int movieId, {
    String language = 'en-US',
  }) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId/credits?api_key=$apiKey&language=$language',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['cast'] as List<dynamic>?) ?? [];
      } else {
        throw Exception('Failed to load cast: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching cast: $e');
    }
  }

  /// ดึงข้อมูลทีมงาน
  Future<List<dynamic>> getMovieCrew(
    int movieId, {
    String language = 'en-US',
  }) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId/credits?api_key=$apiKey&language=$language',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['crew'] as List<dynamic>?) ?? [];
      } else {
        throw Exception('Failed to load crew: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching crew: $e');
    }
  }

  // =============== VIDEOS ===============

  /// ดึงวิดีโอ (Trailers, Teasers)
  Future<List<dynamic>> getMovieVideos(
    int movieId, {
    String language = 'en-US',
  }) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId/videos?api_key=$apiKey&language=$language',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final videos = (data['results'] as List<dynamic>?) ?? [];

        // กรองเฉพาะ YouTube
        return videos.where((v) => v['site'] == 'YouTube').toList();
      } else {
        throw Exception('Failed to load videos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching videos: $e');
    }
  }

  // =============== WATCH PROVIDERS ===============

  /// ดึงข้อมูลแพลตฟอร์มที่ดูหนังได้
  Future<Map<String, dynamic>> getMovieWatchProviders(int movieId) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId/watch/providers?api_key=$apiKey',
      );
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['results'] as Map<String, dynamic>?) ?? {};
      } else {
        throw Exception('Failed to load providers: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching watch providers: $e');
    }
  }

  /// ดึงแพลตฟอร์มสำหรับประเทศไทย
  Future<Map<String, List<dynamic>>> getThailandWatchProviders(
    int movieId,
  ) async {
    final providers = await getMovieWatchProviders(movieId);
    final thData = providers['TH'] as Map<String, dynamic>?;

    if (thData == null) {
      return {
        'flatrate': [],
        'rent': [],
        'buy': [],
      };
    }

    return {
      'flatrate': (thData['flatrate'] as List<dynamic>?) ?? [],
      'rent': (thData['rent'] as List<dynamic>?) ?? [],
      'buy': (thData['buy'] as List<dynamic>?) ?? [],
    };
  }

  // =============== PROFILE SPECIFIC ===============

  /// ดึงหนังสำหรับ Profile (จำนวนจำกัด)
  Future<List<dynamic>> getFavoriteMoviesForProfile({int limit = 12}) async {
    try {
      final movies = await getPopularMovies(page: 1);

      if (movies.length > limit) {
        return movies.sublist(0, limit);
      }
      return movies;
    } catch (e) {
      throw Exception('Error fetching profile movies: $e');
    }
  }

  // =============== IMAGE HELPERS ===============

  /// สร้าง URL สำหรับรูปภาพ
  String imageUrl(String? path, {String size = 'w500'}) {
    if (path == null || path.isEmpty) return '';

    final cleanPath = path.startsWith('/') ? path : '/$path';
    return '$imageBaseUrl/$size$cleanPath';
  }

  /// ตรวจสอบว่ามีรูปภาพหรือไม่
  bool hasImage(String? path) {
    return path != null && path.isNotEmpty;
  }

  /// สร้าง URL รูปหลายขนาด
  Map<String, String> getImageUrls(String? path) {
    if (!hasImage(path)) {
      return {
        'small': '',
        'medium': '',
        'large': '',
        'original': '',
      };
    }

    return {
      'small': imageUrl(path, size: 'w154'),
      'medium': imageUrl(path, size: 'w342'),
      'large': imageUrl(path, size: 'w780'),
      'original': imageUrl(path, size: 'original'),
    };
  }

  // =============== FORMATTING HELPERS ===============

  /// Format rating ให้แสดงทศนิยม 1 ตำแหน่ง
  String formatRating(dynamic rating) {
    if (rating == null) return '0.0';

    if (rating is String) {
      final parsed = double.tryParse(rating);
      return parsed?.toStringAsFixed(1) ?? '0.0';
    }

    if (rating is num) {
      return rating.toStringAsFixed(1);
    }

    return '0.0';
  }

  /// Format วันที่ให้อ่านง่าย
  String formatReleaseDate(String? date) {
    if (date == null || date.isEmpty) return 'Unknown';

    try {
      final parsed = DateTime.parse(date);
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[parsed.month - 1]} ${parsed.day}, ${parsed.year}';
    } catch (e) {
      return date;
    }
  }

  // =============== CACHE SYSTEM ===============

  /// ดึงข้อมูลพร้อม cache
  Future<List<dynamic>> _fetchWithCache(String cacheKey, String url) async {
    // เช็ค cache
    if (_cache.containsKey(cacheKey)) {
      final cached = _cache[cacheKey];
      final timestamp = cached['timestamp'] as DateTime;

      if (DateTime.now().difference(timestamp) < _cacheDuration) {
        return cached['data'] as List<dynamic>;
      }
    }

    // เรียก API
    try {
      final uri = Uri.parse(url);
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = (data['results'] as List<dynamic>?) ?? [];

        // เก็บใน cache
        _cache[cacheKey] = {
          'data': results,
          'timestamp': DateTime.now(),
        };

        return results;
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API Key');
      } else {
        throw Exception('Request failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  /// ล้าง cache ทั้งหมด
  void clearCache() {
    _cache.clear();
  }

  /// ล้าง cache ตาม key
  void clearCacheByKey(String key) {
    _cache.remove(key);
  }
}