import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../constants/constants.dart';  // Import ApiConstants
import '../services/api_service.dart';  // Import Dio instance nếu bạn dùng singleton

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  Map<String, dynamic>? _userData;  // Lưu dữ liệu từ API

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchUserProfile();
  }

  Future<void> _fetchUserProfile() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final userId = auth.user?.id;

    if (userId == null) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không tìm thấy ID người dùng')),
      );
      return;
    }

    try {
      // Gọi API get user by id (dùng Dio instance từ ApiService)
      final response = await ApiService.instance.dio.get(
        '${ApiConstants.baseUrl}/account/all/find-by-id/$userId',
      );

      if (response.statusCode == 200) {
        setState(() {
          _userData = response.data;
          _fullNameController.text = _userData?['fullName'] ?? 'Chưa có';
          _emailController.text = _userData?['email'] ?? 'Chưa có';
          _phoneController.text = _userData?['phone'] ?? 'Chưa có';
          _addressController.text = _userData?['address'] ?? 'Chưa có';
          _isLoading = false;
        });
      } else {
        throw Exception('Lỗi tải thông tin: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi: $e')),
      );
    }
  }

  Future<void> _updateProfile() async {
    // TODO: Gọi API PUT để cập nhật (bạn cần thêm endpoint PUT /account/update/{id})
    // Ví dụ:
    // await ApiService.instance.dio.put(
    //   '${ApiConstants.baseUrl}/account/update/$userId',
    //   data: {
    //     "fullName": _fullNameController.text,
    //     "email": _emailController.text,
    //     "phone": _phoneController.text,
    //     "address": _addressController.text,
    //   },
    // );

    _showSnackBar('Cập nhật thông tin thành công (placeholder)');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin tài khoản'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[200],
              backgroundImage: _userData?['avatar'] != null ? NetworkImage(_userData!['avatar']) : null,
              child: _userData?['avatar'] == null ? const Icon(Icons.person, size: 60, color: Color(0xFF228B22)) : null,
            ),
            const SizedBox(height: 16),
            Text(
              auth.user?.username ?? 'AVan',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              _userData?['email'] ?? 'Chưa có email',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Thông tin chỉnh sửa
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _fullNameController,
                      decoration: const InputDecoration(
                        labelText: 'Họ và tên',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Số điện thoại',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _addressController,
                      decoration: const InputDecoration(
                        labelText: 'Địa chỉ',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Nút cập nhật
            ElevatedButton(
              onPressed: _updateProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF228B22),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Cập nhật thông tin', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 16),

            // Nút đăng xuất
            OutlinedButton(
              onPressed: () {
                Provider.of<AuthProvider>(context, listen: false).logout();
                context.go('/login');
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Đăng xuất', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }
}