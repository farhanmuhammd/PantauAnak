class TeacherDetailModel {
  final String id;

  final String email;

  final String fullName;

  final String classId;
  final String className;

  final DateTime? birthDate;

  final String birthPlace;
  final String gender;
  final String phone;
  final String address;
  final String employeeId;

  TeacherDetailModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.classId,
    required this.className,
    required this.birthDate,
    required this.birthPlace,
    required this.gender,
    required this.phone,
    required this.address,
    required this.employeeId,
  });

  factory TeacherDetailModel.fromJson(Map<String, dynamic> json) {
    final profile = json['profile'];

    return TeacherDetailModel(
      id: profile['_id'] ?? '',

      email: profile['userId']?['email'] ?? '',

      fullName: profile['fullName'] ?? '',

      classId: profile['classId']?['_id'] ?? '',

      className: profile['classId']?['name'] ?? '',

      birthDate: profile['birthDate'] != null
          ? DateTime.parse(profile['birthDate'])
          : null,

      birthPlace: profile['birthPlace'] ?? '',

      gender: profile['gender'] ?? '',

      phone: profile['phone'] ?? '',

      address: profile['address'] ?? '',
      employeeId: profile['employeeId'] ?? '',
    );
  }
}
