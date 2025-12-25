import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../core/service/dio_helper.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  debugPrint('Handling a background message: ${message.messageId}');

  // Optional: You can also use Awesome Notifications here if you want to customize background notifications,
  // but standard FCM notifications usually work fine for background.
}

class PushNotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  static Future<void> initialize() async {
    try {
      // Initialize Awesome Notifications
      await AwesomeNotifications().initialize(
        // set the icon to null if you want to use the default app icon
        null,
        [
          NotificationChannel(
            channelGroupKey: 'basic_channel_group',
            channelKey: 'basic_channel',
            channelName: 'Basic Notifications',
            channelDescription: 'Notification channel for basic tests',
            defaultColor: const Color(0xFF9D50DD),
            ledColor: Colors.white,
            importance: NotificationImportance.High,
            channelShowBadge: true,
          ),
        ],
        // Channel groups are only visual and are not required
        channelGroups: [
          NotificationChannelGroup(
            channelGroupKey: 'basic_channel_group',
            channelGroupName: 'Basic group',
          ),
        ],
        debug: true,
      );

      // Check for permission for Awesome Notifications
      final bool isAllowed = await AwesomeNotifications()
          .isNotificationAllowed();
      if (!isAllowed) {
        // This is just a basic request. In a real app, you might want to show a dialog explaining why.
        await AwesomeNotifications().requestPermissionToSendNotifications();
      }

      // Register background handler
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      final NotificationSettings settings = await _fcm.requestPermission();

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('🔔 Push Notification Service: User granted permission');
      } else {
        debugPrint(
          '🔔 Push Notification Service: User declined or has not accepted permission',
        );
      }

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('🔔 Got a message whilst in the foreground!');
        debugPrint('🔔 Message data: ${message.data}');

        if (message.notification != null) {
          debugPrint(
            '🔔 Message also contained a notification: ${message.notification!.title}',
          );

          // Show Awesome Notification
          AwesomeNotifications().createNotification(
            content: NotificationContent(
              id: message.hashCode,
              channelKey: 'basic_channel',
              title: message.notification!.title,
              body: message.notification!.body,
            ),
          );
        }
      });

      // Handle app opening from a notification
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('🔔 A new onMessageOpenedApp event was published!');
        // Here you can navigate to a specific screen based on message data
      });

      // Get token for debugging or initial setup
      final String? token = await _fcm.getToken();
      debugPrint('🔔 FCM Token: $token');
    } catch (e) {
      debugPrint('🔔 Push Notification Service Initialization Error: $e');
    }
  }

  static Future<void> sendTokenToBackend() async {
    try {
      // Enable auto-init since we are now registering the user for notifications
      await _fcm.setAutoInitEnabled(true);

      final String? token = await _fcm.getToken();
      if (token != null) {
        debugPrint('🚀 Sending FCM Token to Backend: $token');

        final response = await DioHelper.postData(
          url: 'fcm-token',
          query: {
            'fcm_token': token,
            'device_type': Platform.isAndroid ? 'android' : 'ios',
          },
          data: {},
        );

        if (response.statusCode == 200) {
          debugPrint('✅ FCM Token sent successfully to backend');
        } else {
          debugPrint(
            '❌ Failed to send FCM Token to backend: ${response.statusCode}',
          );
        }
      } else {
        debugPrint('⚠️ FCM Token is null, cannot send to backend');
      }
    } catch (e) {
      debugPrint('🔴 Error sending FCM token to backend: $e');
    }
  }
}
