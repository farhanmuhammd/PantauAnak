class ClassManagementModel {
  final String id;
  final String name;

  ClassManagementModel({required this.id, required this.name});

  factory ClassManagementModel.fromJson(Map<String, dynamic> json) {
    return ClassManagementModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
    );
  }
}
