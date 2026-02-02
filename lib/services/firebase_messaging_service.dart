import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:bf_azim/bloc/notification/notification_token_bloc.dart';
import 'package:bf_azim/utils/device_info.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Обработчик фоновых сообщений (должен быть top-level функцией)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Handling a background message: ${message.messageId}');
  debugPrint('Message data: ${message.data}');
  debugPrint('Message notification: ${message.notification?.title}');
}

class FirebaseMessagingService {
  static final FirebaseMessagingService _instance = FirebaseMessagingService._internal();
  factory FirebaseMessagingService() => _instance;
  FirebaseMessagingService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  String? _fcmToken;
  NotificationTokenBloc? _notificationTokenBloc;
  bool _initialized = false;

  /// Инициализация Firebase Messaging
  Future<void> initialize({NotificationTokenBloc? notificationTokenBloc}) async {
    if (_initialized) {
      // Обновляем bloc, если он передан
      if (notificationTokenBloc != null) {
        _notificationTokenBloc = notificationTokenBloc;
      }
      return;
    }
    
    _notificationTokenBloc = notificationTokenBloc ?? NotificationTokenBloc();
    _initialized = true;
    
    // Запрашиваем разрешение на уведомления (iOS)
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    debugPrint('User granted permission: ${settings.authorizationStatus}');

    // Настраиваем обработчик фоновых сообщений
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Для iOS сначала получаем APNS токен с несколькими попытками
    if (Platform.isIOS) {
      await _waitForAPNSToken();
    }

    // Получаем FCM токен (но не отправляем на сервер, если пользователь не авторизован)
    await _getFCMToken();
    
    // Проверяем, авторизован ли пользователь, и если да - отправляем токен
    await _checkAndSendTokenIfAuthorized();

    // Обработка уведомлений, когда приложение открыто
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Обработка нажатий на уведомления, когда приложение было закрыто
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

    // Проверяем, было ли приложение открыто из уведомления
    RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageOpenedApp(initialMessage);
    }

    // Обработка обновления токена
    _firebaseMessaging.onTokenRefresh.listen((newToken) async {
      debugPrint('FCM Token refreshed: $newToken');
      _fcmToken = newToken;
      // Отправляем новый токен на сервер только если пользователь авторизован
      await _checkAndSendTokenIfAuthorized();
    });
  }

  /// Ожидание получения APNS токена (только для iOS)
  /// Пытается получить токен несколько раз с увеличивающимися задержками
  Future<String?> _waitForAPNSToken() async {
    if (!Platform.isIOS) {
      return null;
    }
    
    // Даем время системе зарегистрировать уведомления
    await Future.delayed(const Duration(milliseconds: 500));
    
    const maxAttempts = 10;
    const initialDelay = Duration(milliseconds: 500);
    
    for (int attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final apnsToken = await _firebaseMessaging.getAPNSToken();
        if (apnsToken != null) {
          debugPrint('APNS Token obtained on attempt $attempt: $apnsToken');
          return apnsToken;
        }
        
        if (attempt < maxAttempts) {
          final delay = Duration(milliseconds: initialDelay.inMilliseconds * attempt);
          debugPrint('APNS Token is null, attempt $attempt/$maxAttempts, waiting ${delay.inMilliseconds}ms...');
          await Future.delayed(delay);
        }
      } catch (e) {
        debugPrint('Error getting APNS token (attempt $attempt): $e');
        if (attempt < maxAttempts) {
          final delay = Duration(milliseconds: initialDelay.inMilliseconds * attempt);
          await Future.delayed(delay);
        }
      }
    }
    
    debugPrint('WARNING: APNS token was not obtained after $maxAttempts attempts');
    debugPrint('This may happen if:');
    debugPrint('1. Testing on iOS Simulator (APNS does not work on simulators - use a real device)');
    debugPrint('2. APNS key is not uploaded to Firebase Console');
    debugPrint('3. App is not properly configured for push notifications');
    return null;
  }

  /// Получение FCM токена
  Future<String?> _getFCMToken() async {
    try {
      _fcmToken = await _firebaseMessaging.getToken();
      debugPrint('FCM Token: $_fcmToken');
      // Не отправляем токен здесь - только если пользователь авторизован
      return _fcmToken;
    } catch (e) {
      debugPrint('Error getting FCM token: $e');
      
      // Для iOS, если ошибка связана с APNS, попробуем еще раз после дополнительного ожидания
      if (Platform.isIOS && e.toString().contains('apns-token-not-set')) {
        debugPrint('FCM token failed due to missing APNS token, waiting and retrying...');
        
        // Пробуем еще раз получить APNS токен с более длительным ожиданием
        await Future.delayed(const Duration(seconds: 2));
        final apnsToken = await _waitForAPNSToken();
        
        if (apnsToken != null) {
          try {
            _fcmToken = await _firebaseMessaging.getToken();
            debugPrint('FCM Token (after APNS retry): $_fcmToken');
            return _fcmToken;
          } catch (retryError) {
            debugPrint('Error getting FCM token after APNS retry: $retryError');
          }
        } else {
          debugPrint('APNS token still not available, FCM token cannot be obtained');
          debugPrint('Please ensure:');
          debugPrint('1. You are testing on a REAL iOS device (not simulator)');
          debugPrint('2. APNS key is uploaded to Firebase Console');
          debugPrint('3. Push notification capabilities are enabled in Xcode');
        }
      }
      
      return null;
    }
  }
  
  /// Проверка авторизации и отправка токена, если пользователь авторизован
  Future<void> _checkAndSendTokenIfAuthorized() async {
    try {
      final authToken = await _secureStorage.read(key: 'auth_token');
      if (authToken != null && authToken.isNotEmpty && _fcmToken != null) {
        debugPrint('User is authorized, sending FCM token to server');
        await _sendTokenToServer(_fcmToken!);
      } else {
        debugPrint('User is not authorized, skipping FCM token send');
      }
    } catch (e) {
      debugPrint('Error checking authorization: $e');
    }
  }

  /// Получение текущего FCM токена
  String? get fcmToken => _fcmToken;

  /// Отправка текущего FCM токена на сервер (публичный метод для вызова извне)
  /// Отправляет токен только если пользователь авторизован
  Future<void> sendTokenToServer() async {
    await _checkAndSendTokenIfAuthorized();
  }

  /// Отправка токена на сервер
  Future<void> _sendTokenToServer(String token) async {
    try {
      final deviceId = await DeviceInfo.getDeviceId();
      final platform = DeviceInfo.getPlatform();
      
      if (deviceId.isEmpty) {
        debugPrint('Error: Device ID is empty, cannot send token to server');
        return;
      }

      debugPrint('Sending FCM token to server: token=$token, deviceId=$deviceId, platform=$platform');
      
      _notificationTokenBloc?.add(
        SendNotificationTokenRequested(
          token: token,
          deviceId: deviceId,
          platform: platform,
        ),
      );
    } catch (e) {
      debugPrint('Error sending token to server: $e');
    }
  }

  /// Обработка уведомлений, когда приложение открыто
  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Got a message whilst in the foreground!');
    debugPrint('Message data: ${message.data}');

    if (message.notification != null) {
      debugPrint('Message also contained a notification: ${message.notification}');
      // Здесь можно показать локальное уведомление или обновить UI
    }
  }

  /// Обработка нажатий на уведомления
  void _handleMessageOpenedApp(RemoteMessage message) {
    debugPrint('A new onMessageOpenedApp event was published!');
    debugPrint('Message data: ${message.data}');
    debugPrint('Message notification: ${message.notification?.title}');

    // Здесь можно обработать навигацию на основе данных уведомления
    // Например:
    // if (message.data['type'] == 'collection') {
    //   router.push(CollectionRoute(id: message.data['id']));
    // }
  }

  /// Подписка на топик
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      debugPrint('Subscribed to topic: $topic');
    } catch (e) {
      debugPrint('Error subscribing to topic: $e');
    }
  }

  /// Отписка от топика
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      debugPrint('Unsubscribed from topic: $topic');
    } catch (e) {
      debugPrint('Error unsubscribing from topic: $e');
    }
  }

  /// Удаление токена (при выходе из аккаунта)
  Future<void> deleteToken() async {
    try {
      await _firebaseMessaging.deleteToken();
      _fcmToken = null;
      debugPrint('FCM token deleted');
    } catch (e) {
      debugPrint('Error deleting FCM token: $e');
    }
  }
}

