import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api/services/backtest_api_service.dart';
import '../../core/api/services/base_api_service.dart';

class BacktestController extends GetxController {
  final BacktestApiService _api = BacktestApiService();
  final RxString provinceId = 'kampong-cham'.obs;
  final TextEditingController start = TextEditingController();
  final TextEditingController end = TextEditingController();
  final TextEditingController event = TextEditingController();
  final RxBool loading = false.obs;
  final RxString error = ''.obs;
  final RxList<String> lines = <String>[].obs;

  static final RegExp _date = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  bool _valid(String v) => _date.hasMatch(v) && DateTime.tryParse(v) != null;

  Future<void> run() async {
    error.value = '';
    lines.clear();
    final s = start.text.trim(), e = end.text.trim(), ev = event.text.trim();
    if (!_valid(s) || !_valid(e) || (ev.isNotEmpty && !_valid(ev))) {
      error.value = 'yyyy-MM-dd';
      return;
    }
    loading.value = true;
    try {
      final data = await _api.run(provinceId.value, s, e, event: ev);
      final sum = data['summary'] as Map<String, dynamic>;
      final byLevel = sum['days_by_level'] as Map<String, dynamic>;
      lines.addAll([
        'days: ${sum['days_evaluated']}  (low ${byLevel['low']} / medium ${byLevel['medium']} / high ${byLevel['high']})',
        'first medium: ${sum['first_medium_date'] ?? '-'}',
        'first high: ${sum['first_high_date'] ?? '-'}',
        if (sum['event'] != null)
          'event ${(sum['event'] as Map)['date']}: lead days medium=${(sum['event'] as Map)['lead_days_medium'] ?? '-'}, high=${(sum['event'] as Map)['lead_days_high'] ?? '-'}',
        '${data['note']}',
      ]);
    } on ApiException catch (ex) {
      error.value = ex.message;
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    start.dispose();
    end.dispose();
    event.dispose();
    super.onClose();
  }
}
