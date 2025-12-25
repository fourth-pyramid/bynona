import 'dart:io';
import 'dart:math';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../../../core/service/dio_helper.dart';

/// ================= BACKGROUND HANDLER =================
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('🔕 Background message: ${message.messageId}');
}

/// ================= SERVICE =================
class PushNotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  /// ============== INITIALIZE =================
  static Future<void> initialize() async {
    try {
      /// -------- Awesome Notifications --------
      await AwesomeNotifications().initialize(null, [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'Basic Notifications',
          channelDescription: 'Used for basic push notifications',
          importance: NotificationImportance.High,
          channelShowBadge: true,
          defaultColor: const Color(0xFF9D50DD),
          ledColor: Colors.white,
        ),
      ], debug: true);

      final isAllowed = await AwesomeNotifications().isNotificationAllowed();
      if (!isAllowed) {
        await AwesomeNotifications().requestPermissionToSendNotifications();
      }

      /// -------- Firebase Background --------
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      /// -------- Request Permission --------
      final settings = await _fcm.requestPermission();

      debugPrint('🔔 Notification permission: ${settings.authorizationStatus}');

      /// -------- Foreground Messages --------
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('🔔 Foreground message received');
        debugPrint('📦 Data: ${message.data}');

        if (message.notification != null) {
          AwesomeNotifications().createNotification(
            content: NotificationContent(
              id: Random().nextInt(2147483647),
              channelKey: 'basic_channel',
              title: message.notification!.title,
              body: message.notification!.body,
            ),
          );
        }
      });

      /// -------- Open App From Notification --------
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('📲 App opened from notification');
        // handle navigation here
      });

      /// -------- Get Initial Token --------
      final token = await _fcm.getToken();
      debugPrint('🔥 Initial FCM Token: $token');

      if (token != null) {
        await sendTokenToBackend(token);
      }

      /// -------- TOKEN REFRESH (IMPORTANT) --------
      _fcm.onTokenRefresh.listen((String newToken) async {
        debugPrint('🔄 FCM Token refreshed: $newToken');
        await sendTokenToBackend(newToken);
      });
    } catch (e) {
      debugPrint('❌ Push Notification Init Error: $e');
    }
  }

  static Future<void> sendTokenToBackend(String token) async {
    try {
      debugPrint('🚀 Sending token to backend: $token');

      final response = await DioHelper.postData(
        url: 'fcm-token',
        query: {
          'fcm_token': token,
          'device_type': Platform.isAndroid ? 'android' : 'ios',
        },
        data: {},
      );

      if (response.statusCode == 200) {
        debugPrint('✅ Token sent successfully');
      } else {
        debugPrint('❌ Failed to send token: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('🔴 Send token error: $e');
    }
  }
}
