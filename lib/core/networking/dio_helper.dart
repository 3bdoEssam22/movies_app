import 'dart:developer';
import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import 'api_endpoints.dart';

class DioHelper {
  static Dio? dio;

  static void initDio() {
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        receiveDataWhenStatusError: true,
        headers: {
          'Accept': 'application/json',
          'Authorization': AppConstants.moviesApiKey,
        },
      ),
    );
  }

  static Future<Response<dynamic>> getRequest({
    required String endpoint,
    required Map<String, dynamic> query,
  }) async {
    try {
      final response = await dio!.get(endpoint, queryParameters: query);
      return response;
    } catch (e) {
      log(e.toString());
    }
    throw Exception('Failed to perform GET request');
  }
}
