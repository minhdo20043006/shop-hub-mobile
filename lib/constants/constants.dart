class ApiConstants {
  static const String baseUrl = "http://10.0.2.2:8081/api";

  // Auth
  static const String login = "$baseUrl/auth/login";

  // Product
  static const String productsActive = "$baseUrl/product/all/find-all-product-active";
  static const String productSearch = "$baseUrl/product/search?keyword=";

  // Cart
  static const String cartByAccount = "$baseUrl/cart/";
  static const String addToCart = "$baseUrl/cart/add";
  static const String updateCart = "$baseUrl/cart/update/";
  static const String deleteCart = "$baseUrl/cart/remove/";
  static const String cartTotal = "$baseUrl/cart/total/";

  // Order
  static const String createOrder = "$baseUrl/order/create/";

  // Payment
  static const String paypalCreate = "$baseUrl/payment/paypal/create";
}