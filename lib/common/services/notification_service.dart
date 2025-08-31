import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'local_notifications.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initFCM() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {

      String? token = await _firebaseMessaging.getToken();
      debugPrint('FCM Token: $token');

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        if (message.notification != null) {
          debugPrint('Foreground Notification Title: ${message.notification!.title}');
          debugPrint('Foreground Notification Body: ${message.notification!.body}');

          final title = message.notification!.title ?? "No Title";
          final body = message.notification!.body ?? "No Body";
          final payload = message.data.isNotEmpty ? message.data.toString() : '';

          LocalNotifications.showNotification(
            title: title,
            body: body,
            payload: payload,
          );
        } else {
          debugPrint('Foreground Message Data: ${message.data}');
        }
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        if (message.notification != null) {
          debugPrint('OpenedApp Notification Title: ${message.notification!.title}');
          debugPrint('OpenedApp Notification Body: ${message.notification!.body}');
        } else {
          debugPrint('OpenedApp Message Data: ${message.data}');
        }
      });
    } else {
      debugPrint('User declined or has not accepted permission');
    }
  }
}
