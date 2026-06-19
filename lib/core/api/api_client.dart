import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/app_config.dart';

class ApiClient {
  late Dio dio;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiUrl,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 3),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(AuthInterceptor(_storage));
    dio.interceptors.add(RefreshInterceptor(this, _storage));
  }
}

class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _storage;

  AuthInterceptor(this._storage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _storage.read(key: 'access_token');
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}

class RefreshInterceptor extends Interceptor {
  final ApiClient apiClient;
  final FlutterSecureStorage _storage;

  RefreshInterceptor(this.apiClient, this._storage);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await _storage.read(key: 'refresh_token');
      
      if (refreshToken != null) {
        try {
          // Используем новый экземпляр Dio, чтобы избежать рекурсии интерцепторов
          final refreshDio = Dio(BaseOptions(baseUrl: apiClient.dio.options.baseUrl));
          final response = await refreshDio.post(
            '/auth/refresh',
            data: {'refresh_token': refreshToken},
          );

          if (response.statusCode == 200) {
            final accessToken = response.data['access_token'];
            final newRefreshToken = response.data['refresh_token'];

            await _storage.write(key: 'access_token', value: accessToken);
            await _storage.write(key: 'refresh_token', value: newRefreshToken);

            // Повторяем оригинальный запрос с новым токеном
            final options = err.requestOptions;
            options.headers['Authorization'] = 'Bearer $accessToken';
            
            final retryResponse = await apiClient.dio.fetch(options);
            return handler.resolve(retryResponse);
          }
        } catch (e) {
          // Если refresh не удался, разлогиниваем пользователя
          await _storage.deleteAll();
          // Здесь можно добавить событие для AuthBloc, чтобы перекинуть на /login
        }
      }
    }
    super.onError(err, handler);
  }
}
