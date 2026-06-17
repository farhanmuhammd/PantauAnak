

// class ParentProfileModel {
//   final String id;
//   final String address;
//   final List<ParentInfo> parents;
//   final List<ChildInfo> children;

//   ParentProfileModel({
//     required this.id,
//     required this.address,
//     required this.parents,
//     required this.children,
//   });

//   factory ParentProfileModel.fromJson(Map<String, dynamic> json) {
//     final profile = json['data']['profile'];

//     return ParentProfileModel(
//       id: profile['_id'],
//       address: profile['address'] ?? '',

//       parents: (profile['parents'] as List)
//           .map((e) => ParentInfo.fromJson(e))
//           .toList(),

//       children: (profile['children'] as List)
//           .map((e) => ChildInfo.fromJson(e))
//           .toList(),
//     );
//   }
// }
