import 'package:dio/dio.dart';
import 'package:bf_azim/models/models.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:retrofit/retrofit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

part 'api.g.dart';

class DioClient {
  static final Dio _dio = Dio();
  static bool initialized = false;
  static const _storage = FlutterSecureStorage();

  static void init({String? csrfToken, bool enableLogging = false}) {
    if (initialized) return;
    initialized = true;

    final base = dotenv.env['API_BASE_URL']?.trim();
    if (base == null || base.isEmpty) {
      throw StateError('API_BASE_URL is empty. Load .env before DioClient.init()');
    }

    final headers = <String, dynamic>{'Content-Type': 'application/json', 'Accept': 'application/json'};

    final token = csrfToken ?? dotenv.env['X_CSRF_TOKEN'];
    if (token != null && token.isNotEmpty) {
      headers['X-CSRF-TOKEN'] = token;
    }

    _dio.options
      ..baseUrl = base
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30)
      ..headers = headers;

    // Добавляем interceptor для автоматического добавления токена авторизации
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Получаем токен из хранилища
          final authToken = await _storage.read(key: 'auth_token');
          if (authToken != null && authToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $authToken';
          }
          handler.next(options);
        },
      ),
    );

    if (enableLogging) {
      _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true, error: true));
    }
  }

  static Dio get dio => _dio;
}

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  factory ApiService.create({String? csrfToken, bool enableLogging = false}) {
    DioClient.init(csrfToken: csrfToken, enableLogging: enableLogging);
    return ApiService(DioClient.dio);
  }

  @GET('/api/v1/collections')
  Future<FundraisingResponse> fetchFundraisingItems(
    @Query('active') int? active,
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
  );

  @PATCH('/api/v1/collections/{id}/love')
  Future<FundraisingItem> updateLoveStatus(@Path('id') int itemId, @Body() Map<String, dynamic> body);

  @GET('/api/v1/collections/{id}')
  Future<FundraisingItemResponse> fetchFundraisingItemById(@Path('id') int id);

  @POST('/api/v1/send-code')
  Future<SendCodeResponse> sendCode(@Body() Map<String, dynamic> body);

  @POST('/api/v1/login')
  Future<LoginResponse> login(@Body() Map<String, dynamic> body);

  @GET('/api/v1/news')
  Future<FundraisingResponse> fetchNewsItems(
    @Query('active') int? active,
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
  );

  @GET('/api/v1/faq')
  Future<FaqResponse> fetchFaq();

  @GET('/api/v1/partners')
  Future<PartnersResponse> fetchPartners();

  @GET('/api/v1/programs')
  Future<ProgramsResponse> fetchPrograms(@Query('page') int? page, @Query('per_page') int? perPage);

  @GET('/api/v1/profile')
  Future<ProfileInfoResponse> fetchProfile();

  @PUT('/api/v1/profile')
  Future<ProfileEditResponse> updateProfile(@Body() Map<String, dynamic> body);

  @GET('/api/v1/feedback/categories')
  Future<FeedbackCategoriesResponse> fetchFeedbackCategories();

  @POST('/api/v1/feedback')
  Future<FeedbackSendResponse> sendFeedback(@Body() Map<String, dynamic> body);

  @GET('/api/v1/collections/favorites')
  Future<FundraisingResponse> fetchFavoriteFundraisingItems(
    @Query('active') int? active,
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
  );

  @GET('/api/v1/news/favorites')
  Future<FundraisingResponse> fetchFavoriteNewsItems(
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
  );

  @POST('/api/v1/news/{id}/favorite')
  Future<void> toggleNewsFavorite(@Path('id') int id);

  @POST('/api/v1/collections/{id}/favorite')
  Future<void> addCollectionFavorite(@Path('id') int id);

  @DELETE('/api/v1/collections/{id}/favorite')
  Future<void> removeCollectionFavorite(@Path('id') int id);

  @GET('/api/v1/payment-methods')
  Future<PaymentMethodsResponse> fetchPaymentMethods();

  @POST('/api/v1/payment')
  Future<PaymentResponse> createPayment(@Body() Map<String, dynamic> body);

  @GET('/api/v1/payment/{payment_id}')
  Future<PaymentResponse> checkPaymentStatus(@Path('payment_id') String paymentId);

  @GET('/api/v1/donations')
  Future<DonationsResponse> fetchDonations(@Query('page') int? page, @Query('per_page') int? perPage);

  @POST('/api/v1/notifications/token')
  Future<void> sendNotificationToken(@Body() Map<String, dynamic> body);

  @GET('/api/v1/notifications')
  Future<NotificationResponse> fetchNotifications(@Query('page') int? page, @Query('per_page') int? perPage);

  @GET('/api/v1/achievements')
  Future<AchievementResponse> fetchAchievements();
}
