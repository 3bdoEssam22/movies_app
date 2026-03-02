import 'dart:developer';

import 'package:movie_app/core/networking/api_endpoints.dart';
import 'package:movie_app/core/networking/dio_helper.dart';
import 'package:movie_app/features/models/movie_model.dart';

class TopRatedServices {
  static Future<List<MovieModel>> getTopRatedMovies() async {
    try {
      final response = await DioHelper.getRequest(
        endpoint: ApiEndpoints.topRatedEndpoint,
        query: {},
      );
      final topRatedResponse = TopRatedResponse.fromJson(response.data);
      return topRatedResponse.results;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}
