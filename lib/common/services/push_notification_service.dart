import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart';

class PushNotificationService {
  final String projectId;
  final String serviceAccountPath;
  late final String _fcmEndpoint;

  PushNotificationService()
      : projectId = dotenv.env['PROJECT_ID'] ?? '',
        serviceAccountPath = dotenv.env['SERVICE_PATH_ID'] ?? '' {
    _fcmEndpoint =
    'https://fcm.googleapis.com/v1/projects/$projectId/messages:send';
  }

  Future<String> _getAccessToken() async {
    final credentials = ServiceAccountCredentials.fromJson(
      json.decode(await rootBundle.loadString(serviceAccountPath)),
    );
    final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];
    final client = await clientViaServiceAccount(credentials, scopes);
    final accessToken = client.credentials.accessToken.data;
    client.close();
    return accessToken;
  }

  Future<void> sendPushNotification({
    required String fcmToken,
    required String title,
    required String body,
  }) async {
    try {
      final accessToken = await _getAccessToken();
      final response = await http.post(
        Uri.parse(_fcmEndpoint),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode({
          'message': {
            'token': fcmToken,
            'notification': {
              'title': title,
              'body': body,
            },
            'data': {
              'click_action': 'FLUTTER_NOTIFICATION_CLICK',
              'custom_key': 'custom_value',
            }
          },
        }),
      );
      if (response.statusCode == 200) {
        debugPrint('Push notification sent successfully');
      } else {
        debugPrint('Failed to send push notification: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error sending push notification: $e');
    }
  }
}

