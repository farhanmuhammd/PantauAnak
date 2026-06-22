class CreateTeacherRequest {
  final String email;
  final String password;

  final String classId;

  final String fullName;
  final String employeeId;

  final DateTime birthDate;
  final String birthPlace;

  final String gender;
  final String phone;
  final String address;

  CreateTeacherRequest({
    required this.email,
    required this.password,
    required this.classId,
    required this.fullName,
    required this.employeeId,
    required this.birthDate,
    required this.birthPlace,
    required this.gender,
    required this.phone,
    required this.address,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password,
      "classId": classId,
      "fullName": fullName,
      "employeeId": employeeId,
      "birthDate": birthDate.toIso8601String(),
      "birthPlace": birthPlace,
      "gender": gender,
      "phone": phone,
      "address": address,
    };
  }
}
