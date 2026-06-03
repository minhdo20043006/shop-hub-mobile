import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderScreen extends StatelessWidget {
  final int orderId;

  const OrderScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    // Nếu orderId <= 0 → coi như thất bại
    final bool isSuccess = orderId > 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Xác nhận đơn hàng'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSuccess ? Icons.check_circle : Icons.error_outline,
                size: 100,
                color: isSuccess ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 24),
              Text(
                isSuccess ? 'Đặt hàng thành công!' : 'Đặt hàng thất bại',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isSuccess ? Colors.green : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              if (isSuccess) ...[
                Text(
                  'Order ID: $orderId',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Cảm ơn bạn đã mua sắm! Chúng tôi sẽ liên hệ sớm.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ] else ...[
                const Text(
                  'Có lỗi xảy ra. Vui lòng thử lại hoặc liên hệ hỗ trợ.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () => context.go('/home'),
                icon: const Icon(Icons.shopping_bag),
                label: const Text('Tiếp tục mua sắm'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF228B22),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go('/orders'),
                child: const Text('Xem đơn hàng của tôi', style: TextStyle(color: Color(0xFF228B22))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}