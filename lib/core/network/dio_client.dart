import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app_doctruyen/core/constants/app_constants.dart';

class DioClient {
  late Dio dio;
  static const String baseUrl = AppConstants.baseUrl;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(milliseconds: AppConstants.connectTimeout),
        receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
        headers: {'Accept': 'application/json', 'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final userToken = prefs.getString('user_token');
          final guestToken = prefs.getString('guest_token');

          if (userToken != null && userToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $userToken';
          } else if (guestToken != null && guestToken.isNotEmpty) {
            options.headers['X-Guest-Token'] = guestToken;
          }

          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.remove('user_token');
            // TODO: Trigger logout event / redirect to login
          }
          return handler.next(e);
        },
      ),
    );
  }
}
