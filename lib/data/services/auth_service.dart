import 'package:app_doctruyen/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:developer';

class AuthService extends GetxService {
  late final Dio _dio;
  final RxBool isInitialized = false.obs;

  Future<AuthService> init() async {
    _dio = Get.put(DioClient()).dio;
    await _ensureGuestToken();
    isInitialized.value = true;
    return this;
  }

  Future<void> _ensureGuestToken() async {
    final prefs = await SharedPreferences.getInstance();
    final guestToken = prefs.getString('guest_token');
    final userToken = prefs.getString('user_token');

    // Nếu đã log in hoặc đã có guest token thì k cần xin nữa
    if ((userToken != null && userToken.isNotEmpty) || (guestToken != null && guestToken.isNotEmpty)) {
      return;
    }

    try {
      String deviceId = 'unknown_device_${DateTime.now().millisecondsSinceEpoch}';
      log('Requesting guest token from: /init-guest', name: 'AuthService');
      
      final response = await _dio.post('/init-guest', data: {
        'device_id': deviceId,
      });

      log('API Response Status: ${response.statusCode}', name: 'AuthService');
      log('API Response Data: ${response.data}', name: 'AuthService');

      if (response.statusCode == 200 && response.data['guest_token'] != null) {
        await prefs.setString('guest_token', response.data['guest_token']);
        log('Guest token saved: ${response.data["guest_token"]}', name: 'AuthService');
      }
    } on DioException catch (e) {
      log('Dio Error: ${e.message}', name: 'AuthService');
      log('Dio Response Body: ${e.response?.data}', name: 'AuthService');
      log('Dio Error Type: ${e.type}', name: 'AuthService');
    } catch (e) {
      log('AuthService Init Guest Error: $e', name: 'AuthService');
    }
  }
}
