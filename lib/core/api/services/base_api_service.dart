import 'package:dio/dio.dart';

import '../api_config.dart';
import '../token_store.dart';

class ApiException implements Exception {
  ApiException(this.message, [this.statusCode]);

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// Shared Dio client + error mapping. Concrete services extend this class.
class BaseApiService {
  static final Dio _dio = _build();

  static Dio _build() {
    final dio = Dio(BaseOptions(
      baseUrl: ApiConfig.v1,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Accept': 'application/json'},
    ));
    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      final token = TokenStore.token;
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
    }));
    return dio;
  }

  /// Runs [call] and converts transport errors into [ApiException].
  Future<T> request<T>(Future<Response<dynamic>> Function(Dio dio) call, T Function(dynamic data) parse) async {
    try {
      final response = await call(_dio);
      return parse(response.data);
    } on DioException catch (e) {
      throw ApiException(_message(e), e.response?.statusCode);
    }
  }

  String _message(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['detail'] != null) {
      final detail = data['detail'];
      return detail is String ? detail : detail.toString();
    }
    return e.message ?? 'Network error';
  }
}
