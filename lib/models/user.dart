class User {
  final int? id;
  final String username;
  final String token;
  final String? fullName;
  final String? email;
  final String? phone;
  final String? address;
  final String? dob;
  final String? avatar;
  final String? status;

  User({
    this.id,
    required this.username,
    required this.token,
    this.fullName,
    this.email,
    this.phone,
    this.address,
    this.dob,
    this.avatar,
    this.status,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int?,
      username: json['username'] ?? '',
      token: json['token'] ?? json['accessToken'] ?? '',
      fullName: json['fullName'] ?? json['full_name'],
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      dob: json['dob'] ?? '',
      avatar: json['avatar'] ?? '',
      status: json['status'] ?? '',
    );
  }
}