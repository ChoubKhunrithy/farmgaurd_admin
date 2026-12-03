class ReportModel {
  ReportModel({
    required this.id,
    required this.createdAt,
    required this.provinceId,
    required this.kind,
    required this.severity,
    required this.note,
    required this.status,
    this.lat,
    this.lon,
  });

  final String id;
  final String createdAt;
  final String provinceId;
  final String kind; // flood | dry_spell | crop_damage
  final int severity; // 1..3
  final String note;
  final String status; // pending | verified | rejected
  final double? lat;
  final double? lon;

  factory ReportModel.fromJson(Map<String, dynamic> j) => ReportModel(
        id: j['id'] as String,
        createdAt: j['created_at'] as String,
        provinceId: j['province_id'] as String,
        kind: j['kind'] as String,
        severity: (j['severity'] as num).toInt(),
        note: j['note'] as String,
        status: j['status'] as String,
        lat: (j['lat'] as num?)?.toDouble(),
        lon: (j['lon'] as num?)?.toDouble(),
      );
}
