import 'package:dio/dio.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_request.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_response.dart';

import '../domain/net_core_auth_repository.dart';

class NetCoreAuthRepositoryImpl extends NetCoreAuthRepository {
  final Dio dio;
  final String authUrl;

  NetCoreAuthRepositoryImpl({required this.dio, required this.authUrl});

  @override
  Future<LoginResponse> loginWithCredentials(String email, String password) async {
    try {
      final response = await dio.post<dynamic>(
        authUrl,
        data: LoginRequest(email: email, password: password).toJson(),
      );
      return LoginResponse.fromJson(response.data);
    } catch (e) {
      return LoginResponse().copyWith(success: false, errorMessage: e.toString());
    }
  }
}
