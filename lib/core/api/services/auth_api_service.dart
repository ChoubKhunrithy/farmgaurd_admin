import 'base_api_service.dart';

class AuthApiService extends BaseApiService {
  /// Returns the JWT access token.
  Future<String> login(String email, String password) => request(
        (dio) => dio.post('/auth/login', data: {'email': email, 'password': password}),
        (data) => (data as Map<String, dynamic>)['access_token'] as String,
      );

  Future<String> me() => request(
        (dio) => dio.get('/auth/me'),
        (data) => (data as Map<String, dynamic>)['email'] as String,
      );
}
