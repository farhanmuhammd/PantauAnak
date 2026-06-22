class ChildModel {
  final String id;

  final String childName;

  final String classId;
  final String className;

  final String parentName;

  ChildModel({
    required this.id,
    required this.childName,
    required this.classId,
    required this.className,
    required this.parentName,
  });

  factory ChildModel.fromJson(Map<String, dynamic> json) {
    final child = json['children'][0];

    final parent = json['parents'][0];

    return ChildModel(
      id: json['_id'] ?? '',
      childName: child['fullName'] ?? '',
      classId: child['classId']?['_id'] ?? '',
      className: child['classId']?['name'] ?? '',
      parentName: parent['fullName'] ?? '',
    );
  }
}
