import '../../../models/report_model.dart';
import 'base_api_service.dart';

class ReportsApiService extends BaseApiService {
  /// [status] pending | verified | rejected (non-verified needs the admin token).
  Future<List<ReportModel>> list(String status) => request(
        (dio) => dio.get('/reports', queryParameters: {'status': status}),
        (data) => (data as List).map((e) => ReportModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<void> setStatus(String id, String status) => request(
        (dio) => dio.patch('/reports/$id', queryParameters: {'status': status}),
        (_) {},
      );
}
