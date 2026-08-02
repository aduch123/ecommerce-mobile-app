import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/cart_item.dart';
import '../../../core/models/product.dart';
import '../data/cart_storage.dart';

final cartStorageProvider = Provider((ref) => CartStorage());

class CartNotifier extends StateNotifier<List<CartItem>> {
  final CartStorage _storage;

  CartNotifier(this._storage) : super([]) {
    _loadCart();
  }

  Future<void> _loadCart() async {
    state = await _storage.loadCart();
  }

  void addProduct(Product product) {
    final existingIndex = state.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      state = [
        for (final item in state)
          if (item.product.id == product.id) item.copyWith(quantity: item.quantity + 1) else item
      ];
    } else {
      state = [...state, CartItem(product: product, quantity: 1)];
    }
    _storage.saveCart(state);
  }

  void incrementQuantity(int productId) {
    state = [
      for (final item in state)
        if (item.product.id == productId) item.copyWith(quantity: item.quantity + 1) else item
    ];
    _storage.saveCart(state);
  }

  void decrementQuantity(int productId) {
    state = [
      for (final item in state)
        if (item.product.id == productId && item.quantity > 1)
          item.copyWith(quantity: item.quantity - 1)
        else if (item.product.id != productId)
          item
    ];
    _storage.saveCart(state);
  }

  void removeProduct(int productId) {
    state = state.where((item) => item.product.id != productId).toList();
    _storage.saveCart(state);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier(ref.read(cartStorageProvider));
});

final cartTotalProvider = Provider<double>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0.0, (sum, item) => sum + item.subtotal);
});

final cartItemCountProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + item.quantity);
});