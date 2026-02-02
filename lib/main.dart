import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_list_cubit.dart';
import 'package:bf_azim/bloc/notification/notification_token_bloc.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:bf_azim/services/firebase_messaging_service.dart';

String phone = '';
String name = '';
String email = '';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env.prod');
  } catch (e) {
    print('Warning: .env.prod file not found: $e');
  }

  // Инициализация Firebase
  try {
    await Firebase.initializeApp();
    print('Firebase initialized successfully');
  } catch (e) {
    print('Error initializing Firebase: $e');
  }

  // Восстанавливаем данные пользователя из хранилища
  await _restoreUserData();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(const MyApp());
}

Future<void> _restoreUserData() async {
  try {
    const storage = FlutterSecureStorage();
    final savedPhone = await storage.read(key: 'user_telephone');
    final savedEmail = await storage.read(key: 'user_email');
    final savedToken = await storage.read(key: 'auth_token');

    if (savedPhone != null && savedToken != null) {
      phone = savedPhone;
      print('Восстановлены данные пользователя: phone=$phone');
    }

    if (savedEmail != null) {
      email = savedEmail;
      print('Восстановлен email пользователя: email=$email');
    }

    if (savedPhone == null && savedToken == null && savedEmail == null) {
      print('Сохраненные данные пользователя не найдены');
    }

    // Настраиваем Dio для использования токена в запросах
    // Это нужно сделать до создания ApiService
    // DioClient будет инициализирован при первом создании ApiService
  } catch (e) {
    print('Ошибка при восстановлении данных пользователя: $e');
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

final router = AppRouter();

class _MyAppState extends State<MyApp> {
  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;
  late final NotificationTokenBloc _notificationTokenBloc;

  @override
  void initState() {
    super.initState();
    _notificationTokenBloc = NotificationTokenBloc();
    // Инициализируем Firebase Messaging с bloc
    FirebaseMessagingService().initialize(notificationTokenBloc: _notificationTokenBloc);
    _initDeepLinks();
  }

  void _initDeepLinks() {
    _appLinks = AppLinks();

    // Обработка начальной ссылки (если приложение открыто по ссылке)
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) {
        _handleDeepLink(uri);
      }
    });

    // Подписка на поток ссылок (когда приложение уже открыто)
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (uri) => _handleDeepLink(uri),
      onError: (err) => print('Ошибка обработки deep link: $err'),
    );
  }

  void _handleDeepLink(Uri uri) {
    print('Получен deep link: $uri');
    print('Scheme: ${uri.scheme}, Host: ${uri.host}, Path: ${uri.path}, PathSegments: ${uri.pathSegments}');

    // Парсинг ссылки
    // Формат: azimapp://collection/123 или https://bf-azim.ru/share/collection/123
    String? type;
    String? id;

    if (uri.scheme == 'azimapp') {
      // Custom scheme: azimapp://collection/123 или azimapp://payment/success
      final pathSegments = uri.pathSegments;
      final path = uri.path;
      print('azimapp scheme detected, path: $path, pathSegments: $pathSegments');

      // Обработка успешной оплаты: azimapp://payment/success
      if (pathSegments.isNotEmpty && pathSegments[0] == 'payment' && pathSegments.length >= 2 && pathSegments[1] == 'success') {
        print('Payment success deep link detected');
        _navigateToPaymentSuccess();
        return;
      }

      // Обработка успешной оплаты через share: azimapp://share/payment/{collectionId}
      // ID 99999999999 используется для подписки
      if (pathSegments.isNotEmpty && pathSegments[0] == 'share' && pathSegments.length >= 3 && pathSegments[1] == 'payment') {
        final collectionId = pathSegments[2];
        print('Payment success via share deep link detected: collectionId = $collectionId');
        
        // Проверяем query параметр return_url - если там ID 99999999999, то это подписка
        final returnUrl = uri.queryParameters['return_url'];
        final isSubscription = returnUrl != null && returnUrl.contains('99999999999');
        
        // Если ID 99999999999 в path или в return_url - это подписка
        if (collectionId == '99999999999' || isSubscription) {
          print('Subscription payment detected (collectionId: $collectionId, return_url: $returnUrl)');
          _navigateToPaymentSubscribeSuccess();
          return;
        }
        // Иначе это обычная оплата сбора
        _navigateToPaymentSuccess();
        return;
      }

      // Парсим путь: /collection/15 -> ['collection', '15']
      if (pathSegments.length >= 2) {
        type = pathSegments[0];
        id = pathSegments[1];
        print('Parsed from pathSegments - type: $type, id: $id');
      } else if (pathSegments.length == 1) {
        // Если только один сегмент, считаем его ID, а type = 'collection'
        type = 'collection';
        id = pathSegments[0];
        print('Single segment, using as collection id: $id');
      } else if (path.isNotEmpty) {
        // Альтернативный способ: парсим путь напрямую
        final parts = path.split('/').where((p) => p.isNotEmpty).toList();
        print('Parsing from path directly, parts: $parts');
        if (parts.length >= 2) {
          type = parts[0];
          id = parts[1];
          print('Parsed from path - type: $type, id: $id');
        } else if (parts.length == 1) {
          type = 'collection';
          id = parts[0];
          print('Single part from path, using as collection id: $id');
        }
      }
    } else if ((uri.scheme == 'http' || uri.scheme == 'https') &&
        (uri.host == 'bf-azim.ru' ||
            uri.host.endsWith('.bf-azim.ru') ||
            uri.host == 'einshtp2.beget.tech' ||
            uri.host.endsWith('.beget.tech'))) {
      // Universal link: https://bf-azim.ru/share/collection/123 или http://einshtp2.beget.tech/share/collection/19
      final pathSegments = uri.pathSegments;

      // Обработка успешной оплаты: https://bf-azim.ru/payment/success
      if (pathSegments.isNotEmpty && pathSegments[0] == 'payment' && pathSegments.length >= 2 && pathSegments[1] == 'success') {
        print('Payment success universal link detected');
        _navigateToPaymentSuccess();
        return;
      }

      // Обработка успешной оплаты через share: https://bf-azim.ru/share/payment/{collectionId}
      // ID 99999999999 используется для подписки
      if (pathSegments.isNotEmpty && pathSegments[0] == 'share' && pathSegments.length >= 3 && pathSegments[1] == 'payment') {
        final collectionId = pathSegments[2];
        print('Payment success via share link detected: collectionId = $collectionId');
        
        // Проверяем query параметр return_url - если там ID 99999999999, то это подписка
        final returnUrl = uri.queryParameters['return_url'];
        final isSubscription = returnUrl != null && returnUrl.contains('99999999999');
        
        // Если ID 99999999999 в path или в return_url - это подписка
        if (collectionId == '99999999999' || isSubscription) {
          print('Subscription payment detected (collectionId: $collectionId, return_url: $returnUrl)');
          _navigateToPaymentSubscribeSuccess();
          return;
        }
        // Иначе это обычная оплата сбора
        _navigateToPaymentSuccess();
        return;
      }

      if (pathSegments.isNotEmpty && pathSegments[0] == 'share' && pathSegments.length >= 3) {
        type = pathSegments[1];
        id = pathSegments[2];
      }
      // Legacy support: https://bf-azim.ru/fundraising/18
      else if (pathSegments.length >= 2 && pathSegments[0] == 'fundraising') {
        type = 'collection';
        id = pathSegments[1];
      }
    }
    // Legacy support: bfazim://fundraising/18
    else if (uri.scheme == 'bfazim' && uri.host == 'fundraising') {
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        type = 'collection';
        id = pathSegments.first;
      }
    }

    print('Final parsed - type: $type, id: $id');

    if (type != null && id != null) {
      final parsedId = int.tryParse(id);
      print('Parsed ID: $parsedId');
      if (parsedId != null) {
        _navigateToContent(type, parsedId);
      } else {
        print('Ошибка: не удалось распарсить ID: $id');
      }
    } else {
      print('Ошибка: type или id null. type: $type, id: $id');
    }
  }

  void _navigateToPaymentSuccess() {
    print('Навигация к экрану успешной оплаты');
    // Небольшая задержка, чтобы роутер был готов
    Future.delayed(const Duration(milliseconds: 500), () {
      try {
        router.push(const PaymentSuccessRoute());
        print('Навигация к экрану успешной оплаты выполнена');
      } catch (e, stackTrace) {
        print('Ошибка при навигации к экрану успешной оплаты: $e');
        print('StackTrace: $stackTrace');
      }
    });
  }

  void _navigateToPaymentSubscribeSuccess() {
    print('Навигация к экрану успешной оплаты подписки');
    // Небольшая задержка, чтобы роутер был готов
    Future.delayed(const Duration(milliseconds: 500), () {
      try {
        router.push(const PaymentSubscribeSuccessRoute());
        print('Навигация к экрану успешной оплаты подписки выполнена');
      } catch (e, stackTrace) {
        print('Ошибка при навигации к экрану успешной оплаты подписки: $e');
        print('StackTrace: $stackTrace');
      }
    });
  }

  void _navigateToContent(String type, int id) {
    print('Навигация к контенту: type=$type, id=$id');
    // Небольшая задержка, чтобы роутер был готов
    Future.delayed(const Duration(milliseconds: 500), () {
      try {
        // Навигация к нужному экрану
        switch (type) {
          case 'collection':
            // В проекте используется fundraising вместо collection
            print('Переход к сбору с ID: $id');
            router.push(FundraisingInfoByIdRoute(id: id));
            print('Навигация выполнена');
            break;
          case 'news':
            // TODO: Добавить роут для новостей когда будет реализован
            // router.push(NewsInfoByIdRoute(id: id));
            print('Навигация к новости $id (роут еще не реализован)');
            break;
          case 'report':
            // TODO: Добавить роут для отчетов когда будет реализован
            // router.push(ReportInfoByIdRoute(id: id));
            print('Навигация к отчету $id (роут еще не реализован)');
            break;
          default:
            print('Неизвестный тип контента: $type');
        }
      } catch (e, stackTrace) {
        print('Ошибка при навигации: $e');
        print('StackTrace: $stackTrace');
      }
    });
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    _notificationTokenBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => FundraisingListCubit()),
        BlocProvider.value(value: _notificationTokenBloc),
      ],
      child: BlocListener<NotificationTokenBloc, NotificationTokenState>(
        listener: (context, state) {
          if (state is NotificationTokenSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Токен отправлен'),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        child: ScreenUtilInit(
          designSize: const Size(390, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1)),
            child: MaterialApp.router(
              title: 'BF Azim',
              theme: ThemeData(fontFamily: 'InterTight', useMaterial3: true, scaffoldBackgroundColor: AppColors.backgroundColor),
              routerConfig: router.config(),
            ),
          );
        },
        ),
      ),
    );
  }
}
