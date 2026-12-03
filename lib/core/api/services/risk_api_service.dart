import '../../../models/risk_model.dart';
import 'base_api_service.dart';

class RiskApiService extends BaseApiService {
  /// Risk for every province. [crop] is rice | maize | cassava | vegetables.
  Future<List<RiskModel>> all({String crop = 'rice'}) => request(
        (dio) => dio.get('/risk', queryParameters: {'crop': crop}),
        (data) => ((data as Map<String, dynamic>)['items'] as List)
            .map((e) => RiskModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
