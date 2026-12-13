import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_request.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_response.dart';
import 'package:michele_library/features/auth_net_core/data/models/net_core_config.dart';
import 'package:michele_library/features/auth_net_core/domain/token_storage_repository.dart';

import '../../firebase/data/firestore_mixin.dart';
import '../domain/entities/login_result_entity.dart';
import '../domain/entities/net_core_config_entity.dart';
import '../domain/net_core_auth_repository.dart';

class NetCoreAuthRepositoryImpl extends NetCoreAuthRepository with FirestoreHelp {
  final FirebaseFirestore? _firestore;
  final TokenStorageRepository _tokenStorage;
  final Dio _dio;
  final String _authUrl;

  NetCoreAuthRepositoryImpl({this._firestore, required this._tokenStorage, required this._dio, required this._authUrl});

  @override
  Future<NetCoreConfigEntity?> readConfig(String path, String doc) async {
    if (_firestore != null) {
      final dto = await readOne(
        _firestore,
        path,
        NetCoreConfig.fromFirestore,
        (NetCoreConfig elem, options) => elem.toFirestore(),
        doc,
        Source.server,
      );
      return dto?.toEntity();
    } else {
      return null;
    }
  }

  @override
  Future<LoginResultEntity> loginWithCredentials(String email, String password) async {
    try {
      final response = await _dio.post<dynamic>(
        _authUrl,
        data: LoginRequest(email: email, password: password).toJson(),
      );

      final loginResponse = LoginResponse.fromJson(response.data);

      if (loginResponse.success == true && (loginResponse.accessToken?.trim().isNotEmpty ?? false)) {
        // Save tokens securely
        await _tokenStorage.saveTokens(
          accessToken: loginResponse.accessToken!,
          refreshToken: loginResponse.refreshToken,
          displayName: loginResponse.user?.displayName ?? loginResponse.user?.email,
        );
      }
      return loginResponse.toEntity();
    } on DioException catch (e) {
      debugPrint(e.toString());
      if (e.response?.data is Map<String, dynamic>) {
        final errorResponse = LoginResponse.fromJson(e.response!.data as Map<String, dynamic>);
        return errorResponse
            .copyWith(success: false, errorMessage: errorResponse.errorMessage ?? errorResponse.title ?? e.message)
            .toEntity();
      }
      return LoginResultEntity(success: false, errorMessage: e.message ?? e.toString());
    } catch (e) {
      debugPrint(e.toString());
      return LoginResultEntity(success: false, errorMessage: e.toString());
    }
  }
}
