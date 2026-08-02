import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../product_details/presentation/product_details_screen.dart';
import '../providers/product_provider.dart';
import '../../../core/widgets/loading_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/empty_state.dart';
import 'widgets/product_card.dart';
import '../../cart/providers/cart_provider.dart';
import 'widgets/home_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(filteredProductsProvider);
    final categories = ref.watch(categoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
            child: HomeHeader(
              onSearchChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
            ),
          ),
            SliverToBoxAdapter(
              child: categories.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (items) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final isTablet = constraints.maxWidth >= 600;

                      final categoryWidgets = [
                        _CategoryChip(
                          label: 'All',
                          selected: selectedCategory == null,
                          onTap: () {
                            ref
                                .read(selectedCategoryProvider.notifier)
                                .state = null;
                          },
                        ),
                        ...items.map(
                          (cat) => _CategoryChip(
                            label: cat,
                            selected: selectedCategory == cat,
                            onTap: () {
                              ref
                                  .read(selectedCategoryProvider.notifier)
                                  .state = cat;
                            },
                          ),
                        ),
                      ];

                      if (isTablet) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: categoryWidgets,
                          ),
                        );
                      }

                      return SizedBox(
                        height: 55,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          children: categoryWidgets,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(
                  height: 120,
                  child: Center(
                    child: Text('SUMMARY CARDS'),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  height: 150,
                  child: Center(
                    child: Text('PROMO BANNER'),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Popular Products',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            products.when(
              loading: () => const SliverFillRemaining(
                child: LoadingState(),
              ),
              error: (_, _) => SliverFillRemaining(
                child: ErrorState(
                  message: 'Something went wrong loading products.',
                  onRetry: () {
                    ref.invalidate(productsProvider);
                  },
                ),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return const SliverFillRemaining(
                    child: EmptyState(
                      message: 'No products match your search.',
                    ),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 20,
                  ),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = items[index];

                        return ProductCard(
                          product: product,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailsScreen(
                                  product: product,
                                ),
                              ),
                            );
                          },
                          onAddToCart: () {
                            ref
                                .read(cartProvider.notifier)
                                .addProduct(product);
                          },
                        );
                      },
                      childCount: items.length,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 190,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.68,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}