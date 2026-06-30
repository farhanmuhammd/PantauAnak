class TrackingModel {
  final String id;

  final String childName;

  final String parentName;

  final String status;

  final DateTime createdAt;

  TrackingModel({
    required this.id,
    required this.childName,
    required this.parentName,
    required this.status,
    required this.createdAt,
  });

  factory TrackingModel.fromJson(Map<String, dynamic> json) {
    final parentProfile = json['parentProfileId'];

    return TrackingModel(
      id: json['_id'] ?? '',

      childName: parentProfile['children']?.isNotEmpty == true
          ? parentProfile['children'][0]['fullName'] ?? '-'
          : '-',

      parentName: parentProfile['parents']?.isNotEmpty == true
          ? parentProfile['parents'][0]['fullName'] ?? '-'
          : '-',

      status: json['status'] ?? '',

      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
