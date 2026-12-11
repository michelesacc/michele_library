import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_request.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_response.dart';
import 'package:michele_library/features/auth_net_core/data/models/net_core_config.dart';
import 'package:michele_library/features/auth_net_core/domain/token_storage_repository.dart';

import '../../firebase/data/firestore_mixin.dart';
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
  Future<void> loginWithCredentials(String email, String password) async {
    try {
      final response = await _dio.post<dynamic>(
        _authUrl,
        data: LoginRequest(email: email, password: password).toJson(),
      );

      final loginResponse = LoginResponse.fromJson(response.data);

      if (loginResponse.success == true && loginResponse.accessToken != null) {
        // Save tokens securely
        await _tokenStorage.saveTokens(
          accessToken: loginResponse.accessToken!,
          refreshToken: loginResponse.refreshToken,
          displayName: loginResponse.user?.displayName ?? loginResponse.user?.email,
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
