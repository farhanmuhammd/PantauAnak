import '../../parent/models/parent_profile_model.dart';

class VerifyTrackingResponse {
  final ParentProfileModel profile;

  VerifyTrackingResponse({required this.profile});

  factory VerifyTrackingResponse.fromJson(Map<String, dynamic> json) {
    return VerifyTrackingResponse(
      profile: ParentProfileModel.fromProfileJson(json['profile']),
    );
  }
}
