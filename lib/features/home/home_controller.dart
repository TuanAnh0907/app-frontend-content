import 'dart:developer';

import 'package:app_doctruyen/core/models/story.dart';
import 'package:app_doctruyen/data/services/api_service.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  var hottestStories = <Story>[].obs;
  var newlyUpdatedStories = <Story>[].obs;
  var completedStories = <Story>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    isLoading.value = true;
    try {
      // Gọi song song 3 API: Lấy truyện hot, truyện mới và truyện hoàn thành
      final results = await Future.wait([
        _apiService.getStories(page: 1, isHot: true),
        _apiService.getStories(page: 1), // Truyện mới nhất (sort default)
        _apiService.getStories(page: 1, status: 1), // Truyện hoàn thành (status = 1)
      ]);

      if (results.length == 3) {
        hottestStories.value = results[0];
        newlyUpdatedStories.value = results[1];
        completedStories.value = results[2];
      }
    } catch (e) {
      log('Error fetching home data: \$e', name: 'HomeController');
    } finally {
      isLoading.value = false;
    }
  }
}
