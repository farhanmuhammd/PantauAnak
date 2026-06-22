class ChildDetailModel {
  final String id;

  final String email;

  final String address;

  final ChildInfo child;

  final List<ParentInfo> parents;

  ChildDetailModel({
    required this.id,
    required this.email,
    required this.address,
    required this.child,
    required this.parents,
  });

  factory ChildDetailModel.fromJson(Map<String, dynamic> json) {
    final profile = json['profile'];

    return ChildDetailModel(
      id: profile['_id'] ?? '',

      email: profile['userId']?['email'] ?? '',

      address: profile['address'] ?? '',

      child: ChildInfo.fromJson(profile['children'][0]),

      parents: (profile['parents'] as List)
          .map((e) => ParentInfo.fromJson(e))
          .toList(),
    );
  }
}

class ChildInfo {
  final String fullName;

  final String birthPlace;

  final DateTime? birthDate;

  final String gender;

  final String classId;

  final String className;

  ChildInfo({
    required this.fullName,
    required this.birthPlace,
    required this.birthDate,
    required this.gender,
    required this.classId,
    required this.className,
  });

  factory ChildInfo.fromJson(Map<String, dynamic> json) {
    return ChildInfo(
      fullName: json['fullName'] ?? '',

      birthPlace: json['birthPlace'] ?? '',

      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,

      gender: json['gender'] ?? '',

      classId: json['classId']?['_id'] ?? '',

      className: json['classId']?['name'] ?? '',
    );
  }
}

class ParentInfo {
  final String fullName;

  final String birthPlace;

  final DateTime? birthDate;

  final String gender;

  final String phone;

  ParentInfo({
    required this.fullName,
    required this.birthPlace,
    required this.birthDate,
    required this.gender,
    required this.phone,
  });

  factory ParentInfo.fromJson(Map<String, dynamic> json) {
    return ParentInfo(
      fullName: json['fullName'] ?? '',

      birthPlace: json['birthPlace'] ?? '',

      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,

      gender: json['gender'] ?? '',

      phone: json['phone'] ?? '',
    );
  }
}
