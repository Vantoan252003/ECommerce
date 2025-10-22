import 'package:shared_preferences/shared_preferences.dart';

class TokenService {
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final auth_token = prefs.getString('auth_token');
    print(auth_token);
    return auth_token;
  }
}
