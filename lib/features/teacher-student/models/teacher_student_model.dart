class TeacherStudentModel {
  final String id;

  final String childName;

  final String classId;

  final String className;

  final String parentName;

  final String email;

  TeacherStudentModel({
    required this.id,
    required this.childName,
    required this.classId,
    required this.className,
    required this.parentName,
    required this.email,
  });

  factory TeacherStudentModel.fromJson(Map<String, dynamic> json) {
    final child = (json['children'] as List).first;

    final parent = (json['parents'] as List).first;

    final classData = child['classId'];

    return TeacherStudentModel(
      id: json['_id'] ?? '',

      childName: child['fullName'] ?? '',

      classId: classData?['_id'] ?? '',

      className: classData?['name'] ?? '',

      parentName: parent['fullName'] ?? '',

      email: json['userId']?['email'] ?? '',
    );
  }
}
