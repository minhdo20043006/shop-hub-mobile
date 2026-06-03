import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shop_hub/screens/chat_screen.dart';
import 'package:shop_hub/screens/profile_screen.dart';

import 'providers/auth_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/order_screen.dart';
import 'screens/payment_success_screen.dart';
import 'models/product.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => HomeScreen(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final product = state.extra as Product?;
        return ProductDetailScreen(product: product ?? Product(id: 0, name: '', description: '', price: 0, imageUrl: ''));
      },
    ),
    GoRoute(
      path: '/cart',
      builder: (context, state) => CartScreen(),
    ),
    GoRoute(
      path: '/order/:orderId',
      builder: (context, state) {
        final orderId = int.tryParse(state.pathParameters['orderId'] ?? '0') ?? 0;
        return OrderScreen(orderId: orderId);
      },
    ),
    GoRoute(
      path: '/payment-success/:orderId',
      builder: (context, state) {
        final orderId = int.tryParse(state.pathParameters['orderId'] ?? '0') ?? 0;
        return PaymentSuccessScreen(orderId: orderId);
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => ProfileScreen(),
    ),
    GoRoute(
      path: '/order/:orderId',
      builder: (context, state) {
        final orderId = int.tryParse(state.pathParameters['orderId'] ?? '0') ?? 0;
        return OrderScreen(orderId: orderId);
      },
    ),

    GoRoute(
      path: '/chat',
      builder: (context, state) => ChatScreen(),  // Tạo file ChatScreen sau
    ),
  ],
  redirect: (context, state) {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final isAuthenticated = auth.isAuthenticated;

    if (!isAuthenticated && state.uri.path != '/login' && state.uri.path != '/splash') {
      return '/login';
    }

    if (isAuthenticated && state.uri.path == '/login') {
      return '/home';
    }

    return null;
  },
);