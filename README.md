# 📱 Shop Hub — Mobile App

Ứng dụng mobile cho hệ thống thương mại điện tử Shop Hub,
xây dựng bằng Flutter & Dart.

## 📌 Giới thiệu

Ứng dụng dành cho khách hàng mua sắm trực tuyến với đầy đủ
tính năng từ duyệt sản phẩm, đặt hàng đến thanh toán
và theo dõi đơn hàng.

## ⚙️ Công nghệ sử dụng

- Flutter & Dart
- Provider (state management)
- REST API integration
- WebSocket (chat realtime)

## 🚀 Tính năng chính

- Đăng ký / Đăng nhập
- Duyệt sản phẩm theo danh mục
- Xem chi tiết sản phẩm
- Giỏ hàng và đặt hàng
- Thanh toán
- Chat realtime với Seller
- Quản lý hồ sơ cá nhân
- Theo dõi đơn hàng

## 🗂️ Cấu trúc project
lib/
├── models/      # Data models
├── providers/   # State management
├── screens/     # Các màn hình
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   ├── cart_screen.dart
│   ├── order_screen.dart
│   ├── chat_screen.dart
│   └── profile_screen.dart
├── services/    # Gọi API
├── widgets/     # Reusable components
└── routes.dart  # Điều hướng

## ▶️ Cách chạy project

1. Clone repo về máy
2. Cài Flutter SDK: [flutter.dev](https://flutter.dev)
3. Đảm bảo **API backend** đang chạy
   → Xem: [Shop Hub API](https://github.com/minhdo20043006/shop-hub-api)
4. Cập nhật `lib/constants/constants.dart` với địa chỉ IP máy chủ
5. Chạy lệnh:
flutter pub get
flutter run

## 🔗 Các repo liên quan

- [Shop Hub API](https://github.com/minhdo20043006/shop-hub-api)
  — REST API Backend (Spring Boot)
- [Shop Hub Admin](https://github.com/minhdo20043006/shop-hub-admin)
  — Trang quản trị web (Spring MVC)

## 👨‍💻 Nhóm phát triển

Dự án nhóm — Computing Project, Aptech 2026  
**Đỗ Quốc Minh** (minhdo20043006) — Fullstack Developer
