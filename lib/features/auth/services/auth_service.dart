import 'package:dio/dio.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';

import '../../../core/network/dio_client.dart';

class AuthService {
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await DioClient.dio.post(
        '/auth/login',
        data: request.toJson(),
      );


      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      rethrow;
    }
  }
}
