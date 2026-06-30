class TrackingDetailModel {
  final String id;

  final String childName;

  final String parentName;

  final String parentPhone;

  final String className;

  final String status;

  final List<TrackingHistoryModel> histories;

  TrackingDetailModel({
    required this.id,
    required this.childName,
    required this.parentName,
    required this.parentPhone,
    required this.className,
    required this.status,
    required this.histories,
  });

  factory TrackingDetailModel.fromJson(Map<String, dynamic> json) {
    final tracking = json['tracking'];

    final parentProfile = tracking['parentProfileId'];

    return TrackingDetailModel(
      id: tracking['_id'],

      childName: parentProfile['children'][0]['fullName'] ?? '-',

      parentName: parentProfile['parents'][0]['fullName'] ?? '-',

      parentPhone: parentProfile['parents'][0]['phone'] ?? '-',

      className: tracking['classId']?['name'] ?? '-',

      status: tracking['status'] ?? '',

      histories: (tracking['statusHistory'] as List)
          .map((e) => TrackingHistoryModel.fromJson(e))
          .toList(),
    );
  }
}

class TrackingHistoryModel {
  final String status;

  final DateTime timestamp;

  TrackingHistoryModel({required this.status, required this.timestamp});

  factory TrackingHistoryModel.fromJson(Map<String, dynamic> json) {
    return TrackingHistoryModel(
      status: json['status'],

      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
