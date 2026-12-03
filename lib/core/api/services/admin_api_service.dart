import 'base_api_service.dart';

class AdminApiService extends BaseApiService {
  /// {provinces, reports: {pending, verified, rejected}, telegram_subscribers}
  Future<Map<String, dynamic>> stats() => request(
        (dio) => dio.get('/admin/stats'),
        (data) => data as Map<String, dynamic>,
      );
}
