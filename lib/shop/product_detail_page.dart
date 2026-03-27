// lib/shop/product_detail_page.dart
import 'package:flutter/material.dart';
import 'api_service.dart';
import 'product.dart';

class ProductDetailPage extends StatelessWidget {
  final int productId;
  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();
    return Scaffold(
      appBar: AppBar(title: const Text('Product Detail')),
      body: FutureBuilder<Product>(
        future: api.fetchProductById(productId),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48),
                  const SizedBox(height: 12),
                  Text('โหลดข้อมูลไม่สำเร็จ\n${snap.error}', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('ย้อนกลับ'),
                  ),
                ],
              ),
            );
          }
          final p = snap.data!;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: p.imageUrl == null
                      ? const Center(child: Icon(Icons.image_not_supported, size: 64))
                      : Image.network(p.imageUrl!, fit: BoxFit.contain),
                ),
                const SizedBox(height: 16),
                Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(p.detail),
                const SizedBox(height: 12),
                Text('฿${p.price}', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text('ADD TO CART'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
