import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  static Future<String?> login(String email, String password) async {

    final url = Uri.parse('https://reqres.in/api/login');

    final response = await http.post(
      url,
      body: {
        "email": email,
        "password": password,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token'];
    } else {
      return null;
    }
  }
}
