import 'base_api_service.dart';

class BacktestApiService extends BaseApiService {
  /// Dates are yyyy-MM-dd. [event] is an optional documented flood date.
  Future<Map<String, dynamic>> run(String provinceId, String start, String end, {String? event}) => request(
        (dio) => dio.get('/backtest/$provinceId', queryParameters: {
          'start': start,
          'end': end,
          if (event != null && event.isNotEmpty) 'event': event,
        }),
        (data) => data as Map<String, dynamic>,
      );
}
