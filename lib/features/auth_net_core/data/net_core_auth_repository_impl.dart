import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_request.dart';

import '../domain/net_core_auth_repository.dart';

class NetCoreAuthRepositoryImpl extends NetCoreAuthRepository {
  final Dio dio;
  final String authUrl;

  NetCoreAuthRepositoryImpl({required this.dio, required this.authUrl});

  @override
  Future<void> loginWithCredentials(String email, String password) async {
    try {
      final response = await dio.post<dynamic>(
        authUrl,
        data: LoginRequest(email: email, password: password).toJson(),
      );
      debugPrint(response.toString());
    } on DioException catch (e) {
      debugPrint(e.toString());
    }
  }
}
