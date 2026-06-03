import 'package:flutter/material.dart';
import '../models/cart_model.dart';
import '../services/api_service.dart';

class CartProvider with ChangeNotifier {
  List<CartModel> _cartItems = [];

  List<CartModel> get cartItems => _cartItems;

  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + (item.totalPrice ?? 0));

  Future<void> loadCart(int accountId) async {
    try {
      _cartItems = await ApiService.instance.getCartByAccount(accountId);
      notifyListeners();
    } catch (e) {
      debugPrint('Load cart error: $e');
    }
  }

  Future<void> addToCart(int accountId, int productId, int quantity) async {
    try {
      await ApiService.instance.addToCart(accountId, productId, quantity);
      await loadCart(accountId);  // FIXED: Reload sau add
      notifyListeners();
    } catch (e) {
      debugPrint('Add to cart error: $e');
    }
  }

  Future<void> updateQuantity(int accountId, int cartId, int quantity) async {
    try {
      await ApiService.instance.updateCart(cartId, quantity);
      await loadCart(accountId);  // FIXED: Reload giỏ
      notifyListeners();
    } catch (e) {
      debugPrint('Update quantity error: $e');
    }
  }

  Future<void> removeFromCart(int accountId, int cartId) async {
    try {
      await ApiService.instance.deleteCart(cartId);
      await loadCart(accountId);
      notifyListeners();
    } catch (e) {
      debugPrint('Remove cart error: $e');
    }
  }

  Future<int> placeOrder(int accountId, int paymentMethodId, String shippingAddress) async {
    try {
      final orderId = await ApiService.instance.createOrder(accountId, paymentMethodId, shippingAddress);
      if (orderId > 0) {
        _cartItems.clear();
        notifyListeners();
        print('Order created successfully with ID: $orderId');
      }
      return orderId;
    } catch (e) {
      debugPrint('Place order error: $e');
      return 0;
    }
  }
}