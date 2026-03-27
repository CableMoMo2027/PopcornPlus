// lib/shop/api_service.dart
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:http/http.dart' as http;

import 'product.dart';

/// ปรับ baseUrl ให้ตรงกับอุปกรณ์ที่รัน
/// - Android emulator: http://10.0.2.2:3000
/// - iOS simulator/desktop: http://localhost:3000
/// - มือถือจริง: http://<IPคอมคุณ>:3000  (แก้ในฟังก์ชันนี้)
String get baseUrl {
  if (Platform.isAndroid) return 'http://10.0.2.2:3000';
  return 'http://localhost:3000';
}

class ApiService {
  final http.Client _client;
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  static const _timeout = Duration(seconds: 15);

  Future<List<Product>> fetchProducts() async {
    final uri = Uri.parse('$baseUrl/products');
    final res = await _client.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Fetch products failed: ${res.statusCode}');
    }
    final List list = jsonDecode(res.body) as List;
    return list.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Product> fetchProductById(int id) async {
    final uri = Uri.parse('$baseUrl/products/$id');
    final res = await _client.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Fetch product #$id failed: ${res.statusCode}');
    }
    return Product.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // (ไม่จำเป็นต่อการแสดงผล แต่เผื่อใช้งานต่อ)
  Future<Product> createProduct(Product p) async {
    final res = await _client.post(
      Uri.parse('$baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': p.name,
        'price': p.price,
        'detail': p.detail,
        'imageUrl': p.imageUrl,
      }),
    ).timeout(_timeout);
    if (res.statusCode != 201) {
      throw Exception('Create failed: ${res.statusCode}');
    }
    return Product.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}
