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

  factory TrackingModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return TrackingModel(
      id: json['_id'],

      childName:
          json['parentProfileId']
                  ['children'][0]
              ['fullName'] ??
          '',

      parentName:
          json['parentProfileId']
                  ['parents'][0]
              ['fullName'] ??
          '',

      status: json['status'] ?? '',

      createdAt:
          DateTime.parse(
        json['createdAt'],
      ),
    );
  }
}