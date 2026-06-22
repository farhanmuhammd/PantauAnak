class TeacherModel {
  final String id;
  final String email;
  final String role;

  final String fullName;
  final DateTime? birthDate;
  final String birthPlace;
  final String gender;
  final String phone;
  final String address;
  final String employeeId;

  final String classId;
  final String className;

  TeacherModel({
    required this.id,
    required this.email,
    required this.role,
    required this.fullName,
    required this.birthDate,
    required this.birthPlace,
    required this.gender,
    required this.phone,
    required this.address,
    required this.employeeId,
    required this.classId,
    required this.className,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      id: json['_id'] ?? '',

      email: json['userId']?['email'] ?? '',

      role: json['userId']?['role'] ?? '',

      fullName: json['fullName'] ?? '',

      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,

      birthPlace: json['birthPlace'] ?? '',

      gender: json['gender'] ?? '',

      phone: json['phone'] ?? '',

      address: json['address'] ?? '',

      employeeId: json['employeeId'] ?? '',

      classId: json['classId']?['_id'] ?? '',

      className: json['classId']?['name'] ?? '',
    );
  }
}
