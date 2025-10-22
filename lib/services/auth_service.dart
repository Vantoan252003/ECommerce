import 'dart:convert';
import 'package:fresh_store_ui/api/api_endpoints.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // 🟢 Đăng nhập
  static Future<bool> signIn(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email và mật khẩu không được để trống');
    }

    final url = Uri.parse("${ApiEndpoint.baseUrl}${ApiEndpoint.login}");
    print('day du $url');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token =
            data['token'] ?? data['accessToken'] ?? data['data']?['token'];

        if (token != null && token is String && token.isNotEmpty) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', token);
          return true;
        }
        throw Exception('Server trả về không có token');
      } else {
        final body = jsonDecode(response.body);
        final message = body['message'] ?? 'Lỗi server: ${response.statusCode}';
        throw Exception(message);
      }
    } catch (e) {
      throw Exception('Không thể kết nối tới server: ${e.toString()}');
    }
  }

  // 🟣 Đăng ký
  static Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    final url = Uri.parse("${ApiEndpoint.baseUrl}${ApiEndpoint.register}");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
          "fullName": fullName,
          "phone": phone,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true; // đăng ký thành công
      } else {
        final body = jsonDecode(response.body);
        final msg = body['message'] ?? 'Lỗi đăng ký: ${response.statusCode}';
        throw Exception(msg);
      }
    } catch (e) {
      throw Exception('Không thể kết nối tới server: ${e.toString()}');
    }
  }

  // 🔴 Đăng xuất
  static Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // 🟢 Kiểm tra có token không (đã đăng nhập chưa)
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token') != null;
  }

  // 🟣 Lấy token hiện tại
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }
}
