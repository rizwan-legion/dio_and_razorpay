import 'dart:convert';
import 'package:http/http.dart' as http;

class FCMService {
  static Future<void> sendPushMessage({
    required String targetToken,
    required String title,
    required String body,
  }) async {
    const String accessToken = "YOUR_OAUTH2_ACCESS_TOKEN";
    const String projectId = "your-project-id";

    final url = Uri.parse(
        "https://fcm.googleapis.com/v1/projects/$projectId/messages:send");

    final payload = {
      "message": {
        "token": targetToken,
        "notification": {
          "title": title,
          "body": body,
        },
      }
    };

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      print("✅ Notification sent successfully!");
    } else {
      print("❌ Failed with code ${response.statusCode}: ${response.body}");
    }
  }
}
