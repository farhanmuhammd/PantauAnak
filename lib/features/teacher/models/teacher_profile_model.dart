class TeacherProfileModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String address;

  TeacherProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
  });

  factory TeacherProfileModel.fromJson(Map<String, dynamic> json) {
    final profile = json['data']['profile'];

    return TeacherProfileModel(
      id: profile['_id'] ?? '',
      fullName: profile['fullName'] ?? '',
      email: profile['userId']['email'] ?? '',
      phone: profile['phone'] ?? '',
      address: profile['address'] ?? '',
    );
  }
}
