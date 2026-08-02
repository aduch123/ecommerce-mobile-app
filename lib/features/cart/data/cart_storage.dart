import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/models/cart_item.dart';

class CartStorage {
  static const String _cartKey = 'cart_items';

  Future<void> saveCart(List<CartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = items.map((item) => item.toJson()).toList();
    await prefs.setString(_cartKey, jsonEncode(jsonList));
  }

  Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cartKey);
    if (raw == null) return [];
    final List<dynamic> decoded = jsonDecode(raw);
    return decoded.map((json) => CartItem.fromJson(json as Map<String, dynamic>)).toList();
  }
}