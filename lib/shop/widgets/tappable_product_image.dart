
// lib/shop/widgets/tappable_product_image.dart
import 'package:flutter/material.dart';
import '../api_service.dart';
import '../product.dart';
import '../product_detail_page.dart';

/// A drop-in wrapper that makes an image tappable.
/// On tap, it fetches the product by [productId] and shows a bottom sheet
/// with product details. It also provides a button to navigate to full detail page.
class TappableProductImage extends StatelessWidget {
  final int productId;
  final String? imageUrl;
  final Widget? child;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const TappableProductImage.image({
    super.key,
    required this.productId,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
  }) : child = null;

  const TappableProductImage.child({
    super.key,
    required this.productId,
    required this.child,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
  }) : imageUrl = null;

  @override
  Widget build(BuildContext context) {
    final content = imageUrl != null
        ? ClipRRect(
            borderRadius: borderRadius ?? BorderRadius.circular(12),
            child: Image.network(imageUrl!, fit: fit, width: width, height: height),
          )
        : ClipRRect(
            borderRadius: borderRadius ?? BorderRadius.circular(12),
            child: SizedBox(width: width, height: height, child: child),
          );

    return InkWell(
      borderRadius: borderRadius ?? BorderRadius.circular(12),
      onTap: () => _openSheet(context),
      child: content,
    );
  }

  void _openSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _ProductPreviewSheet(productId: productId),
    );
  }
}

class _ProductPreviewSheet extends StatelessWidget {
  final int productId;
  const _ProductPreviewSheet({required this.productId});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();
    return FutureBuilder<Product>(
      future: api.fetchProductById(productId),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 240,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 40),
                const SizedBox(height: 12),
                Text('โหลดข้อมูลไม่สำเร็จ\n${'${snap.error}'}', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ปิด'),
                ),
              ],
            ),
          );
        }
        final p = snap.data!;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (p.imageUrl != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(p.imageUrl!, width: 100, height: 100, fit: BoxFit.cover),
                    )
                  else
                    const SizedBox(width: 100, height: 100, child: Center(child: Icon(Icons.headphones))),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text('\$${p.price}', style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(p.detail),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('ปิด'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProductDetailPage(productId: productId)),
                        );
                      },
                      child: const Text('ดูรายละเอียดเต็ม'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }
}
