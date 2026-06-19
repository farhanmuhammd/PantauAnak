class ParentInfo {
  final String fullName;
  final String phone;
  final String gender;
  final String birthPlace;
  final DateTime birthDate;

  ParentInfo({
    required this.fullName,
    required this.phone,
    required this.gender,
    required this.birthPlace,
    required this.birthDate,
  });

  factory ParentInfo.fromJson(Map<String, dynamic> json) {
    return ParentInfo(
      fullName: json['fullName'] ?? '',
      phone: json['phone'] ?? '',
      gender: json['gender'] ?? '',
      birthPlace: json['birthPlace'] ?? '',
      birthDate: DateTime.parse(json['birthDate']),
    );
  }
}

class ParentProfileModel {
  final String id;
  final String email;
  final String address;

  final List<ParentInfo> parents;

  ParentProfileModel({
    required this.id,
    required this.email,
    required this.address,
    required this.parents,
  });

  ParentInfo? get primaryParent {
    return parents.isNotEmpty ? parents.first : null;
  }

 factory ParentProfileModel.fromJson(Map<String, dynamic> json) {
    final profile = json['data']['profile'];

    return ParentProfileModel(
      id: profile['_id'] ?? '',

      email: profile['userId']['email'] ?? '',

      address: profile['address'] ?? '',

      parents: (profile['parents'] as List)
          .map((e) => ParentInfo.fromJson(e))
          .toList(),
    );
  }

  factory ParentProfileModel.fromProfileJson(Map<String, dynamic> profile) {
    return ParentProfileModel(
      id: profile['_id'] ?? '',

      email: profile['userId']['email'] ?? '',

      address: profile['address'] ?? '',

      parents: (profile['parents'] as List)
          .map((e) => ParentInfo.fromJson(e))
          .toList(),
    );
  }
}
