import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;

class PushService {
  static Future<void> sendNotification(String token, String title, String body) async {
    try {
      final jsonString = await rootBundle.loadString('assets/service-account.json');
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);

      final credentials = ServiceAccountCredentials.fromJson(jsonMap);
      const scopes = ['https://www.googleapis.com/auth/firebase.messaging'];
      final client = await clientViaServiceAccount(credentials, scopes);

      final projectId = "YOUR_PROJECT_ID"; // Replace with your Firebase project ID

      final message = {
        "message": {
          "token": token,
          "notification": {"title": title, "body": body}
        }
      };

      final response = await client.post(
        Uri.parse("https://fcm.googleapis.com/v1/projects/$projectId/messages:send"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        print("✅ Notification sent successfully");
      } else {
        print("❌ Notification failed: ${response.body}");
      }

      client.close();
    } catch (e) {
      print("❌ Error sending notification: $e");
    }
  }
}
