import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../constants/constants.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      final res = await http.get(Uri.parse(ApiConstants.productsActive));
      if (res.statusCode == 200) {
        final List<dynamic> data = json.decode(res.body);
        _products = data.map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint('Fetch products error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchProducts(String keyword) async {
    _isLoading = true;
    notifyListeners();
    try {
      // FIXED: Endpoint đúng từ Postman: /api/product/all/find-by-keyword?keyword=...
      final res = await http.get(Uri.parse('${ApiConstants.baseUrl}/product/all/find-by-keyword?keyword=$keyword'));
      print('API search response status: ${res.statusCode}'); // Log để debug
      print('API search response body: ${res.body}'); // Log JSON trả về
      if (res.statusCode == 200) {
        final List<dynamic> data = json.decode(res.body);
        _products = data.map((e) => Product.fromJson(e)).toList();
        print('Tìm thấy ${_products.length} sản phẩm');
      } else {
        _products = [];
        print('Search API lỗi: ${res.statusCode} - ${res.body}');
      }
    } catch (e) {
      debugPrint('Search error: $e');
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}