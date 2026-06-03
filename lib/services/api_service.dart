import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../constants/constants.dart';
import '../models/cart_model.dart';
import '../providers/auth_provider.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  static ApiService get instance => _instance;

  factory ApiService() => instance;
  ApiService._internal();

  late Dio dio;

  void init(BuildContext context) {
    dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final auth = Provider.of<AuthProvider>(context, listen: false);
        final token = auth.user?.token;
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
          print('Sending Bearer token: $token');
        } else {
          print('No token available - request may fail with 403');
        }
        options.headers['Content-Type'] = 'application/json';
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        String msg = e.response?.data?.toString() ?? e.message ?? 'Lỗi kết nối';
        print('Dio error: $msg - Status: ${e.response?.statusCode}');
        print('Error response body: ${e.response?.data}');

        if (e.response?.statusCode == 403 || e.response?.statusCode == 401) {
          // FIXED: Logout và redirect login nếu 403/401 (token hết hạn hoặc quyền sai)
          final auth = Provider.of<AuthProvider>(context, listen: false);
          auth.logout();
          context.go('/login');
          msg = 'Phiên đăng nhập hết hạn hoặc không có quyền, vui lòng đăng nhập lại.';
        }

        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Lỗi: $msg')));
        return handler.next(e);
      },
    ));
  }

  Future<void> addToCart(int accountId, int productId, int quantity) async {
    await dio.post(ApiConstants.addToCart, data: {
      "accountId": accountId,
      "productId": productId,
      "quantityCart": quantity,
    });
  }

  Future<void> updateCart(int cartId, int quantity) async {
    await dio.put('${ApiConstants.updateCart}$cartId', data: {
      "quantityCart": quantity,
    });
  }

  Future<void> deleteCart(int cartId) async {
    await dio.delete('${ApiConstants.deleteCart}$cartId');  // Sẽ gọi /cart/remove/{id}
  }

  Future<List<CartModel>> getCartByAccount(int accountId) async {
    final res = await dio.get('${ApiConstants.cartByAccount}$accountId');
    return (res.data as List).map((e) => CartModel.fromJson(e)).toList();
  }

  Future<int> createOrder(int accountId, int paymentMethodId, String shippingAddress) async {
    try {
      final res = await dio.post(
        '${ApiConstants.createOrder}$accountId',
        data: {
          "accountId": accountId,
          "paymentMethodId": paymentMethodId,
          "shippingAddress": shippingAddress,
        },
      );
      print('Create order response status: ${res.statusCode}');
      print('Create order response body: ${res.data}');  // Log để debug

      // FIXED: Xử lý response là int trực tiếp (không phải Map)
      final orderId = res.data is int ? res.data as int : (res.data['id'] as int? ?? 0);
      return orderId;
    } catch (e) {
      debugPrint('Create order error: $e');
      return 0;
    }
  }

  Future<String?> createPaypalOrder(int orderId, double amount) async {
    final res = await dio.get(
      ApiConstants.paypalCreate,
      queryParameters: {'orderId': orderId, 'amount': amount},
    );
    return res.data as String?;
  }
}