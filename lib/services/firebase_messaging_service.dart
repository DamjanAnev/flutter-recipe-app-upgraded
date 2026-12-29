import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import 'notification_service.dart';

class FirebaseMessagingService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  static const String webVapidKey =
      'PASTE_YOUR_PUBLIC_VAPID_KEY_HERE';

  static Future<void> initialize() async {
    try {
      // Проверка дали Firebase Messaging е поддржан.
      if (!await _messaging.isSupported()) {
        debugPrint('Firebase Messaging не е поддржан.');
        return;
      }

      // Регистрација за примање пораки.
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        final title = message.notification?.title ?? 'Нов рецепт';
        final body =
            message.notification?.body ?? 'Имаш ново известување!';

        NotificationService.showNotification(
          title: title,
          body: body,
        );
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('Корисникот отвори Firebase известување.');
      });

      // Најавување и добивање токен.
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      debugPrint(
        'Firebase permission: ${settings.authorizationStatus}',
      );

      if (kIsWeb) {
        if (webVapidKey == 'PASTE_YOUR_PUBLIC_VAPID_KEY_HERE') {
          debugPrint('Потребно е да внесеш Web VAPID Key.');
          return;
        }

        final token = await _messaging.getToken(
          vapidKey: webVapidKey,
        );

        debugPrint('Firebase Web Token: $token');
      } else {
        final token = await _messaging.getToken();

        debugPrint('Firebase Android Token: $token');
      }
    } catch (e) {
      debugPrint('Firebase Messaging initialization error: $e');
    }
  }
}