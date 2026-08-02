import 'package:flutter/material.dart';
import '../../../../core/models/product.dart';
import '../../../../core/theme/app_colors.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  const ProductCard({super.key, required this.product, required this.onTap, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          // Added a "cool, little" modern floating shadow, removed the hard border
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              spreadRadius: -2, // Keeps the shadow tight to the card edge
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(6.0),
        child: Stack(
          children: [
            // Main Layout: Using min size prevents the card from ever stretching to fill the grid cell
            Column(
              mainAxisSize: MainAxisSize.min, // CRITICAL: Keeps the card strictly to its content
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Section
                SizedBox(
                  height: 85, // Slightly bumped up to balance the larger icons
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.network(
                            product.image,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(child: Icon(Icons.image_not_supported, color: Colors.grey)),
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: Icon(
                            Icons.favorite_border,
                            size: 20, // Increased size
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                // Text Section
                Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF212121),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGreen,
                  ),
                ),
              ],
            ),
            // Bottom-Right Absolute Cart Button
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: onAddToCart, // Your exact logic kept
                child: Container(
                  padding: const EdgeInsets.all(8), // Increased padding for bigger icon
                  decoration: const BoxDecoration(
                    color: Color(0xFFF0F7F1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shopping_cart_outlined,
                    color: AppColors.primaryGreen,
                    size: 24, // Increased size
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}