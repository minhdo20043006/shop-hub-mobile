import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';

import '../models/cart_model.dart';
import '../services/api_service.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';

class CartItem extends StatefulWidget {
  final CartModel cart;
  final VoidCallback onUpdate;
  final VoidCallback onRemove;
  final Function(String) onShowSnackBar;

  const CartItem({
    super.key,
    required this.cart,
    required this.onUpdate,
    required this.onRemove,
    required this.onShowSnackBar,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  bool _isLoading = false;

  Future<void> _updateQuantity(int newQuantity) async {
    if (newQuantity < 1) return;
    setState(() => _isLoading = true);
    try {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      int accountId = auth.user?.id ?? 1;
      await ApiService.instance.updateCart(widget.cart.id!, newQuantity);
      await Provider.of<CartProvider>(context, listen: false).loadCart(accountId);  // FIXED: Reload giỏ
      widget.onShowSnackBar('Cập nhật số lượng thành công');
    } catch (e) {
      widget.onShowSnackBar('Lỗi cập nhật: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteItem() async {
    setState(() => _isLoading = true);
    try {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      int accountId = auth.user?.id ?? 1;
      await ApiService.instance.deleteCart(widget.cart.id!);
      await Provider.of<CartProvider>(context, listen: false).loadCart(accountId);  // FIXED: Reload giỏ
      widget.onShowSnackBar('Xóa sản phẩm thành công');
    } catch (e) {
      widget.onShowSnackBar('Lỗi xóa: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CachedNetworkImage(
              imageUrl: widget.cart.productPhoto ?? 'assets/images/no_image.png',  // FIXED: Dùng productPhoto
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Image.asset(
                'assets/images/no_image.png',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.cart.productName ?? 'Sản phẩm',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text('\$${widget.cart.price?.toStringAsFixed(2) ?? '0'}',
                      style: const TextStyle(color: Colors.red)),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: _isLoading ? null : () => _updateQuantity((widget.cart.quantity ?? 1) - 1),
                ),
                Text('${widget.cart.quantity ?? 1}'),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: _isLoading ? null : () => _updateQuantity((widget.cart.quantity ?? 1) + 1),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: _isLoading ? null : _deleteItem,
            ),
          ],
        ),
      ),
    );
  }
}