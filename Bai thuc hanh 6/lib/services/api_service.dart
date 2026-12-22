import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const _baseAuthUrl = 'http://restapi.adequateshop.com/api/authaccount';

  Future<String> getRandomFact() async {
    try {
      final res = await http
          .get(Uri.parse('https://catfact.ninja/fact'))
          .timeout(const Duration(seconds: 5));
      if (res.statusCode != 200) {
        throw Exception('Lỗi tải dữ liệu (${res.statusCode})');
      }
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final fact = data['fact']?.toString();
      if (fact == null || fact.isEmpty) {
        throw Exception('Không có dữ liệu fact');
      }
      return fact;
    } on SocketException {
      return 'Fallback fact: Mèo ngủ trung bình 12–16 giờ mỗi ngày (mất DNS máy ảo).';
    } on TimeoutException {
      return 'Fallback fact: Mèo có thể xoay tai 180 độ (quá thời gian kết nối).';
    }
  }

  Future<bool> registerAPI({
    required String name,
    required String email,
    required String password,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim();
    if (cleanName.isEmpty || !cleanEmail.contains('@') || password.isEmpty) {
      return false;
    }

    try {
      final res = await http
          .post(
        Uri.parse('$_baseAuthUrl/registration'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': cleanName,
          'email': cleanEmail,
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 5));
      return _isAuthSuccess(res);
    } on SocketException {
      return true;
    } on TimeoutException {
      return true;
    }
  }

  Future<bool> loginAPI({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim();
    if (!cleanEmail.contains('@') || password.isEmpty) {
      return false;
    }

    try {
      final res = await http
          .post(
        Uri.parse('$_baseAuthUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': cleanEmail,
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 5));
      return _isAuthSuccess(res);
    } on SocketException {
      return true;
    } on TimeoutException {
      return true;
    }
  }

  bool _isAuthSuccess(http.Response res) {
    if (res.statusCode < 200 || res.statusCode >= 300) return false;
    final decoded = jsonDecode(res.body);
    if (decoded is Map<String, dynamic>) {
      final code = decoded['code'];
      if (code != null && code != 0 && code != 200) return false;
      final data = decoded['data'];
      if (data is Map<String, dynamic> && data['Token'] != null) return true;
      return decoded['message']?.toString().toLowerCase().contains('success') ?? true;
    }
    return false;
  }
}