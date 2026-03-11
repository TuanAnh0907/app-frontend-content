import 'package:app_doctruyen/core/network/dio_client.dart';
import 'package:app_doctruyen/core/models/story.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'dart:developer';

class ApiService extends GetxService {
  late final Dio _dio;

  ApiService() {
    _dio = Get.find<DioClient>().dio;
  }

  Future<List<Story>> getStories({int page = 1, int? status, bool? isHot}) async {
    try {
      final query = <String, dynamic>{'page': page};
      if (status != null) query['status'] = status;
      if (isHot != null) query['is_hot'] = isHot ? 1 : 0;

      final response = await _dio.get('/stories', queryParameters: query);

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        return data.map((json) => Story.fromJson(json)).toList();
      }
    } catch (e) {
      log('Failed to get stories: $e', name: 'ApiService');
    }
    return [];
  }
}
