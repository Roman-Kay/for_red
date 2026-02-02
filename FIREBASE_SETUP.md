# Настройка Firebase Cloud Messaging для Push-уведомлений

## Шаги настройки

### 1. Создание проекта в Firebase Console

1. Перейдите на [Firebase Console](https://console.firebase.google.com/)
2. Создайте новый проект или выберите существующий
3. Добавьте приложение для Android и iOS

### 2. Настройка Android

#### 2.1. Добавление google-services.json

1. В Firebase Console перейдите в настройки проекта → "Ваши приложения" → Android
2. Зарегистрируйте приложение с package name: `com.example.bf_azim`
3. Скачайте файл `google-services.json`
4. Поместите файл в `android/app/google-services.json`

#### 2.2. Проверка настроек

Убедитесь, что в `android/app/build.gradle.kts` добавлен плагин:
```kotlin
plugins {
    ...
    id("com.google.gms.google-services")
}
```

И в `android/build.gradle.kts` добавлен classpath:
```kotlin
buildscript {
    dependencies {
        classpath("com.google.gms:google-services:4.4.2")
    }
}
```

### 3. Настройка iOS

#### 3.1. Добавление GoogleService-Info.plist

1. В Firebase Console перейдите в настройки проекта → "Ваши приложения" → iOS
2. Зарегистрируйте приложение с Bundle ID (из Xcode)
3. Скачайте файл `GoogleService-Info.plist`
4. Откройте проект в Xcode: `ios/Runner.xcworkspace`
5. Перетащите `GoogleService-Info.plist` в папку `Runner` в Xcode
6. Убедитесь, что файл добавлен в Target "Runner"

#### 3.2. Настройка Capabilities

1. В Xcode выберите проект Runner
2. Перейдите в "Signing & Capabilities"
3. Добавьте "Push Notifications"
4. Добавьте "Background Modes" и включите:
   - Remote notifications
   - Background fetch

#### 3.3. Настройка APNs (Apple Push Notification service)

1. В Apple Developer Console создайте APNs ключ или сертификат
2. Загрузите его в Firebase Console:
   - Проект → Настройки → Облачные сообщения → iOS
   - Загрузите APNs Authentication Key или APNs Certificate

### 4. Установка зависимостей

Выполните команду:
```bash
flutter pub get
```

### 5. Настройка iOS Pods

```bash
cd ios
pod install
cd ..
```

### 6. Проверка работы

После настройки приложение автоматически:
- Инициализирует Firebase при запуске
- Запросит разрешение на уведомления (iOS)
- Получит FCM токен
- Будет готово к получению push-уведомлений

### 7. Отправка токена на сервер

В файле `lib/services/firebase_messaging_service.dart` есть метод `_sendTokenToServer`, который нужно реализовать для отправки FCM токена на ваш backend:

```dart
Future<void> _sendTokenToServer(String token) async {
  // TODO: Реализовать отправку токена на ваш сервер
  // Пример:
  // await apiService.updateFCMToken(token);
}
```

### 8. Обработка уведомлений

Уведомления обрабатываются автоматически:
- **Foreground** (приложение открыто): обрабатывается в `_handleForegroundMessage`
- **Background** (приложение в фоне): обрабатывается в `firebaseMessagingBackgroundHandler`
- **Terminated** (приложение закрыто): обрабатывается при открытии через `getInitialMessage`

### 9. Тестирование

Для тестирования push-уведомлений:
1. Используйте Firebase Console → Cloud Messaging → "Отправить тестовое сообщение"
2. Или используйте API для отправки уведомлений

### 10. Дополнительные возможности

#### Подписка на топики:
```dart
FirebaseMessagingService().subscribeToTopic('news');
```

#### Отписка от топиков:
```dart
FirebaseMessagingService().unsubscribeFromTopic('news');
```

#### Получение текущего токена:
```dart
final token = FirebaseMessagingService().fcmToken;
```

## Важные замечания

1. **Android**: Минимальная версия SDK должна быть 21 или выше для работы с Firebase
2. **iOS**: Требуется действительный Apple Developer аккаунт для тестирования на реальных устройствах
3. **Разрешения**: На Android 13+ требуется явное разрешение `POST_NOTIFICATIONS` (уже добавлено в AndroidManifest.xml)
4. **Фоновые уведомления**: Для iOS требуется настройка Background Modes в Xcode

## Troubleshooting

### Android: "Default FirebaseApp is not initialized"
- Убедитесь, что `google-services.json` находится в `android/app/`
- Проверьте, что плагин `com.google.gms.google-services` применен

### iOS: Уведомления не приходят
- Проверьте, что APNs настроен в Firebase Console
- Убедитесь, что Capabilities добавлены в Xcode
- Проверьте, что `GoogleService-Info.plist` добавлен в проект

### Токен не получается
- Проверьте логи приложения
- Убедитесь, что разрешения на уведомления предоставлены
- Для iOS: проверьте, что приложение запущено на реальном устройстве (симулятор не поддерживает push-уведомления)

