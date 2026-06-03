import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/cart_item.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late int accountId;
  final TextEditingController _shippingAddressController = TextEditingController();
  int _selectedPaymentMethod = 1;  // Default: 1 - Thanh toán khi nhận hàng

  @override
  void initState() {
    super.initState();
    final auth = Provider.of<AuthProvider>(context, listen: false);
    accountId = auth.user?.id ?? 1;
    Provider.of<CartProvider>(context, listen: false).loadCart(accountId);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Giỏ hàng')),
      body: cartProvider.cartItems.isEmpty
          ? const Center(child: Text('Giỏ hàng trống', style: TextStyle(fontSize: 18)))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartProvider.cartItems.length,
              itemBuilder: (context, index) {
                final item = cartProvider.cartItems[index];
                return CartItem(
                  cart: item,
                  onUpdate: () {
                    cartProvider.updateQuantity(accountId, item.id!, item.quantity!);
                    _showSnackBar('Cập nhật số lượng thành công');
                  },
                  onRemove: () {
                    cartProvider.removeFromCart(accountId, item.id!);
                    _showSnackBar('Xóa sản phẩm thành công');
                  },
                  onShowSnackBar: _showSnackBar,
                );
              },
            ),
          ),
          // Phần đặt hàng
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Địa chỉ giao hàng:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                TextField(
                  controller: _shippingAddressController,
                  decoration: InputDecoration(
                    hintText: 'Nhập địa chỉ giao hàng (ví dụ: 123 Lê Lợi, Q1, HCM)',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 16),

                const Text('Phương thức thanh toán:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                DropdownButton<int>(
                  value: _selectedPaymentMethod,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(value: 1, child: Text('Thanh toán khi nhận hàng')),
                    DropdownMenuItem(value: 2, child: Text('Thanh toán online')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value ?? 1;
                    });
                  },
                ),
                const SizedBox(height: 16),

                Text('Tổng: \$${cartProvider.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () async {
                    // FIXED: Kiểm tra giỏ hàng có rỗng không trước khi đặt hàng
                    if (cartProvider.cartItems.isEmpty) {
                      _showSnackBar('Giỏ hàng trống, không thể đặt hàng');
                      return;
                    }

                    final shippingAddress = _shippingAddressController.text.trim();
                    if (shippingAddress.isEmpty) {
                      _showSnackBar('Vui lòng nhập địa chỉ giao hàng');
                      return;
                    }

                    // Gọi placeOrder với 3 tham số
                    int orderId = await cartProvider.placeOrder(accountId, _selectedPaymentMethod, shippingAddress);

                    if (orderId > 0) {
                      _showSnackBar('Đặt hàng thành công! Order ID: $orderId');
                      GoRouter.of(context).go('/order/$orderId');
                    } else {
                      _showSnackBar('Đặt hàng thất bại');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF228B22),
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Đặt hàng', style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}