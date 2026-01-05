import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static String? token;
  final String baseUrl = "http://127.0.0.1:5000/api";

  Future<bool> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      token = data['token'];
      return true;
    }
    return false;
  }

  Future<List> getSkills() async {
    final res = await http.get(
      Uri.parse('$baseUrl/skills'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(res.body);
  }

  Future<void> addSkill(String title, String desc, String cat) async {
    final res = await http.post(
    Uri.parse('$baseUrl/skills'),
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json'
    },
    body: jsonEncode({
      'title': title,
      'description': desc,
      'category': cat,
    }),
  );

  print("Add skill status: ${res.statusCode}");
  print("Add skill body: ${res.body}");
  
  }
}