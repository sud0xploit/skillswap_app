import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ===========================
  // 🔹 BASE URL
  // ===========================
  static const String baseUrl = "http://192.168.132.227/skillswap_api/";

  // ===========================
  // 🔹 SIGNUP API
  // ===========================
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
  // 🔹 GET PROFILE API
  // ===========================
  static Future getProfile(String userId) async {
    final res = await http.get(
      Uri.parse("${baseUrl}get_profile.php?user_id=$userId"),
    );

    return jsonDecode(res.body)["data"];
  }

  // ===========================
  // 🔹 UPDATE PROFILE API
  // ===========================
  static Future updateProfile(
    String userId,
    String name,
    String bio,
    List<String> offer,
    List<String> learn,
  ) async {
    await http.post(
      Uri.parse("${baseUrl}update_profile.php"),
      body: {
        "user_id": userId,
        "name": name,
        "bio": bio,
        "skills_offer": offer.join(","),
        "skills_learn": learn.join(","),
      },
    );
  }

  // ===========================
  // 🔹 COMPLETE ONBOARDING API
  // ===========================
  static Future completeOnboarding(
    String userId,
    String location,
    List<String> offer,
    List<String> learn,
  ) async {
    await http.post(
      Uri.parse("${baseUrl}complete_onboarding.php"),
      body: {
        "user_id": userId,
        "location": location,
        "offer_skills": offer.join(","),
        "learn_skills": learn.join(","),
      },
    );
  }

  // ===========================
  // 🔹 GET USERS API (HOME SCREEN)
  // ===========================
  static Future<List<dynamic>> getUsers(String userId, String search) async {
    final response = await http.get(
      Uri.parse(
        "${baseUrl}get_users.php?user_id=$userId&search=$search",
      ),
    );

    final data = jsonDecode(response.body);
    return data["data"] ?? [];
  }

  // ===========================
  // 🔹 GET SKILLS API
  // ===========================
  static Future<List<dynamic>> getSkills() async {
    final res = await http.get(
      Uri.parse("${baseUrl}get_skills.php"),
    );

    final data = jsonDecode(res.body);
    return data["data"];
  }

  // ===========================
  // 🔹 SEND SWAP REQUEST API (JSON BASED ✅)
  // ===========================
  static Future sendSwapRequest(
  String senderId,
  String receiverId,
  String skill,
  String date,
  String time,
) async {
  final res = await http.post(
    Uri.parse("${baseUrl}send_swap_request.php"),
    // ❗ no headers here
    body: {
      "sender_id": senderId.toString(),
      "receiver_id": receiverId.toString(),
      "skill_id": skill.toString(),
      "date": date.toString(),
      "time": time.toString(),
    },
  );

  print("RAW RESPONSE: ${res.body}");

  try {
    return jsonDecode(res.body);
  } catch (_) {
    return {"status": "error", "message": "Invalid JSON"};
  }
}
  // ===========================
  // 🔹 GET INCOMING REQUESTS API
  // ===========================
  static Future<List<dynamic>> getIncomingRequests(String userId) async {
    final res = await http.get(
      Uri.parse("${baseUrl}get_incoming_requests.php?user_id=$userId"),
    );

    print("INCOMING REQUESTS: ${res.body}");

    final data = jsonDecode(res.body);
    return data["data"] ?? [];
  }

  // ===========================
  // 🔹 UPDATE SWAP STATUS API (ACCEPT / REJECT)
  // ===========================
  static Future updateSwapStatus(String swapId, String status) async {
    final res = await http.post(
      Uri.parse("${baseUrl}update_swap_status.php"),
      body: {
        "swap_id": swapId,
        "status": status,
      },
    );

    print("UPDATE STATUS RESPONSE: ${res.body}");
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





// 🔹 GET MESSAGES
static Future<List<dynamic>> getMessages(String swapId) async {
  final res = await http.get(
    Uri.parse("${baseUrl}get_messages.php?swap_id=$swapId"),
  );

  return jsonDecode(res.body)["data"];
}

// 🔹 SEND MESSAGE
static Future sendMessage(
    String swapId, String senderId, String message) async {
  await http.post(
    Uri.parse("${baseUrl}send_message.php"),
    body: {
      "swap_id": swapId,
      "sender_id": senderId,
      "message": message,
    },
  );
}




static Future<List<dynamic>> getChats(String userId) async {
  final res = await http.get(
    Uri.parse("${baseUrl}get_chats.php?user_id=$userId"),
  );

  return jsonDecode(res.body)["data"] ?? [];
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