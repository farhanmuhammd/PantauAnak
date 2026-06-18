import '../../../core/network/dio_client.dart';
import '../models/parent_profile_model.dart';

class ParentProfileService {
  Future<ParentProfileModel> getProfile() async {
    final response = await DioClient.dio.get('/parent-profiles/me');

    return ParentProfileModel.fromJson(response.data);
  }
}
