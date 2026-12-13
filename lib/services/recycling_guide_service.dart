import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/recycling_guide.dart';

class RecyclingGuideService {
  final Dio _dio;

  RecyclingGuideService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://en.wikipedia.org/api/rest_v1',
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 5),
              sendTimeout: const Duration(seconds: 5),
              headers: {'Accept': 'application/json'},
            ),
          );

  // Map each waste class to its Wikipedia article.
  static const Map<String, String> _articleTitles = {
    'cardboard': 'Paper_recycling',
    'glass': 'Glass_recycling',
    'metal': 'Aluminium_recycling',
    'paper': 'Paper_recycling',
    'plastic': 'Plastic_recycling',
    'trash': 'Waste_management',
  };

  // Fetch recycling information for the predicted waste class.
  Future<RecyclingGuide> fetchGuide(String wasteClass) async {
    final normalizedClass = wasteClass.toLowerCase().trim();
    final articleTitle = _articleTitles[normalizedClass];

    if (articleTitle == null) {
      throw ArgumentError('Unknown waste category: $wasteClass');
    }

    final cancelToken = CancelToken();

    try {
      final response = await _dio
          .get('/page/summary/$articleTitle', cancelToken: cancelToken)
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () {
              cancelToken.cancel('Request timed out.');
              throw TimeoutException('The request took too long.');
            },
          );

      final data = response.data;

      if (data is! Map<String, dynamic>) {
        throw const FormatException('Invalid API response.');
      }

      final guide = RecyclingGuide.fromJson(data);

      // Save the successful API response locally.
      try {
        final prefs = await SharedPreferences.getInstance();

        await prefs.setString(
          'recycling_guide_$normalizedClass',
          jsonEncode(data),
        );
      } catch (_) {
        // Keep the API result even if local saving fails.
      }

      return guide;
    } on DioException catch (error) {
      return await _getCachedGuideOrRethrow(normalizedClass, error);
    } on TimeoutException catch (error) {
      return await _getCachedGuideOrRethrow(
        normalizedClass,
        DioException(
          requestOptions: RequestOptions(path: '/page/summary/$articleTitle'),
          type: DioExceptionType.connectionTimeout,
          message: error.message,
        ),
      );
    }
  }

  // Try to load cached data or rethrow the original request error.
  Future<RecyclingGuide> _getCachedGuideOrRethrow(
    String wasteClass,
    DioException originalError,
  ) async {
    final cachedGuide = await _loadCachedGuide(wasteClass);

    if (cachedGuide != null) {
      return cachedGuide;
    }

    throw originalError;
  }

  // Load a previously saved guide from local storage.
  Future<RecyclingGuide?> _loadCachedGuide(String wasteClass) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final cachedData = prefs.getString('recycling_guide_$wasteClass');

      if (cachedData == null) return null;

      final decodedData = jsonDecode(cachedData);

      if (decodedData is! Map<String, dynamic>) {
        return null;
      }

      final guide = RecyclingGuide.fromJson(decodedData);

      if (guide.extract.trim().isEmpty) {
        return null;
      }

      return guide;
    } catch (_) {
      return null;
    }
  }
}
