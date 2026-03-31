import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.148.227/skillswap_api/";

  
  static Future<Map<String, dynamic>> signup(
      String name, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("${baseUrl}signup.php"),
        body: {
          "name": name,
          "email": email,
          "password": password,
        },
      );

      return _handleResponse(response);
    } catch (e) {
      return _error("Signup failed: $e");
    }
  }


  static Future<List<dynamic>> getSkills() async {
  final response = await http.get(
    Uri.parse("${baseUrl}get_skills.php"),
  );

  final data = jsonDecode(response.body);

  if (data["status"] == "success") {
    return data["data"];
  } else {
    return [];
  }
}

  // ===========================
  // 🔹 LOGIN API
  // ===========================
  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("${baseUrl}login.php"),
        body: {
          "email": email,
          "password": password,
        },
      );

      return _handleResponse(response);
    } catch (e) {
      return _error("Login failed: $e");
    }
  }

  // ===========================
  // 🔹 COMMON RESPONSE HANDLER
  // ===========================
  static Map<String, dynamic> _handleResponse(http.Response response) {
    try {
      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else {
        return _error("Server error: ${response.statusCode}");
      }
    } catch (e) {
      return _error("Invalid response");
    }
  }

  // ===========================
  // 🔹 ERROR FORMAT
  // ===========================
  static Map<String, dynamic> _error(String message) {
    return {
      "status": "error",
      "message": message,
    };
  }
}