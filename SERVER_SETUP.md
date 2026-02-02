# Настройка Universal Links для открытия ссылок в приложении

Чтобы HTTP ссылки `https://bf-azim.ru/fundraising/18` открывались в приложении, а не в браузере, нужно разместить файлы на сервере.

## Для Android

Создайте файл: `https://bf-azim.ru/.well-known/assetlinks.json`

Содержимое (замените `YOUR_SHA256_FINGERPRINT` на fingerprint вашего приложения):
```json
[{
  "relation": ["delegate_permission/common.handle_all_urls"],
  "target": {
    "namespace": "android_app",
    "package_name": "com.example.bf_azim",
    "sha256_cert_fingerprints": [
      "YOUR_SHA256_FINGERPRINT"
    ]
  }
}]
```

**Как получить SHA256 fingerprint:**
```bash
# Для debug версии:
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# Для release версии:
keytool -list -v -keystore /path/to/your/keystore.jks -alias your_alias
```

## Для iOS

Создайте файл: `https://bf-azim.ru/.well-known/apple-app-site-association`

**ВАЖНО:** Файл должен быть без расширения `.json`!

Содержимое (замените `YOUR_TEAM_ID` на ваш Team ID из Apple Developer):
```json
{
  "applinks": {
    "apps": [],
    "details": [
      {
        "appID": "YOUR_TEAM_ID.com.example.bfazimapp",
        "paths": [
          "/fundraising/*"
        ]
      }
    ]
  }
}
```

**Как найти Team ID:**
1. Зайдите в https://developer.apple.com/account
2. Team ID указан в правом верхнем углу

## Проверка

После размещения файлов:

**Android:**
```bash
adb shell pm get-app-links com.example.bf_azim
```

**iOS:**
- Откройте ссылку в Safari
- Должно появиться уведомление "Открыть в приложении"

## Важно

- Файлы должны быть доступны по HTTPS
- Файлы должны возвращать `Content-Type: application/json`
- Для iOS файл должен быть без расширения `.json`
- Может потребоваться время (до 24 часов) для активации

