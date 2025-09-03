import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:cartflow/data/models/home_model.dart';
import 'package:cartflow/data/models/cart_item_model.dart';

class CartViewModel extends ChangeNotifier {
  final Box _box = Hive.box("cartBox");

  List<CartItemModel> get cartItems {
    final data = _box.get("cart", defaultValue: []);
    return (data as List).map((e) {
      return CartItemModel.fromJson(Map<String, dynamic>.from(e));
    }).toList();
  }

  int get cartCount {
    return cartItems.length;
  }

  void addToCart(ProductModel product) {
    final items = cartItems;
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      items[index].quantity++;
    } else {
      items.add(CartItemModel(product: product, quantity: 1));
    }
    _save(items);
  }

  void removeFromCart(ProductModel product) {
    final items = cartItems;
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      if (items[index].quantity > 1) {
        items[index].quantity--;
      } else {
        items.removeAt(index);
      }
    }
    _save(items);
  }

  void removeItemCompletely(ProductModel product) {
    final items = cartItems;
    items.removeWhere((item) => item.product.id == product.id);
    _save(items);
  }

  void clearCart() {
    _box.put("cart", []);
    notifyListeners();
  }

  bool isInCart(int productId) {
    return cartItems.any((item) => item.product.id == productId);
  }

  double get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  void _save(List<CartItemModel> items) {
    _box.put("cart", items.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  void refreshCart() {
    notifyListeners();
  }
}
