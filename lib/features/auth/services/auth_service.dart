import '../models/login_request.dart';
import '../models/login_response.dart';

import '../../../core/network/dio_client.dart';

class AuthService {
  Future<LoginResponse> login(LoginRequest request) async {
    print("=== LOGIN REQUEST ===");
    print(request.toJson());

    final response = await DioClient.dio.post(
      '/auth/login',
      data: request.toJson(),
    );

    print("=== RESPONSE ===");
    print(response.data);

    return LoginResponse.fromJson(response.data);
  }
}
