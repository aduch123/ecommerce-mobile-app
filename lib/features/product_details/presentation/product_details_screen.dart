import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/product.dart';
import '../../../core/theme/app_colors.dart';
import '../../cart/providers/cart_provider.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen, // Extends dark green to the top
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // -------------------- BACKGROUND LAYERS --------------------
            // Dark Green spacer for the status bar area
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 80,
              child: Container(color: AppColors.primaryGreen),
            ),
            // Beige Box for the image
            Positioned(
              top: 0, 
              left: 0, 
              right: 0, 
              height: 360, // Gives huge space to display the full image
              child: Container(
                color: const Color(0xFFF3EFEA), // The exact warm beige from the screenshot
                child: Stack(
                  children: [
                    // The Product Image
                    Center(
                      child: SizedBox(
                        height: 300,
                        child: Image.network(product.image, fit: BoxFit.contain),
                      ),
                    ),
                    // "1 / 5" Badge (Opaque grey pill)
                    Positioned(
                      bottom: 20,
                      left: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCDCDC),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '1 / 5',
                          style: TextStyle(
                            color: Colors.black87, 
                            fontSize: 13, 
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ),
                    ),
                    // Zoom Badge
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.zoom_in, 
                          color: Colors.black87, 
                          size: 22
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // -------------------- FLOATING HEADER BUTTONS --------------------
            // Back Button
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.primaryGreen, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            // Heart Button
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                decoration: const BoxDecoration(color: Color(0xFF2E5B4D), shape: BoxShape.circle),
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, color: AppColors.accentGold, size: 22),
                  onPressed: () {
                    // Wishlist wiring — Tier 2, not built yet (Your exact logic kept)
                  },
                ),
              ),
            ),

            // -------------------- WHITE CONTENT CARD --------------------
            Positioned(
              top: 260, // Starts midway through the beige box for the perfect overlap
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category Tag (Pill with leaf icon)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F6F5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.eco, size: 14, color: AppColors.primaryGreen),
                            const SizedBox(width: 6),
                            Text(
                              product.category,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Title
                      Text(
                        product.title,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),

                      // Subtitle (limited to 2 lines to match UI layout)
                      Text(
                        product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, height: 1.4, color: Colors.grey),
                      ),
                      const SizedBox(height: 12),

                      // Rating Section
                      Row(
                        children: [
                          const Icon(Icons.star, color: Color(0xFFEBB23B), size: 16),
                          const SizedBox(width: 6),
                          Text(
                            '${product.rating.toStringAsFixed(1)} (${product.ratingCount} reviews)',
                            style: const TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Price
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Features Row (Exact matching container)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey.shade200),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildFeatureItem(Icons.shield_outlined, 'Durable\nCanvas'),
                            _buildFeatureItem(Icons.laptop_mac_outlined, '15" Laptop\nCompartment'),
                            _buildFeatureItem(Icons.water_drop_outlined, 'Water\nResistant'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Add to Cart Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            // Your exact logic preserved
                            ref.read(cartProvider.notifier).addProduct(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.title} added to cart'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.shopping_bag_outlined, size: 20),
                              const SizedBox(width: 10),
                              const Text(
                                'Add to cart',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Bottom "Product details" tile
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.description_outlined, color: Colors.black87),
                          title: const Text(
                            'Product details',
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
                          ),
                          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                          onTap: () {
                            // Placeholder for expanded details
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for the 3 feature items
  Widget _buildFeatureItem(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 22, color: AppColors.primaryGreen),
        const SizedBox(height: 6),
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11, 
            fontWeight: FontWeight.w500, 
            color: Colors.black87, 
            height: 1.2
          ),
        ),
      ],
    );
  }
}