import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_request.dart';
import 'package:michele_library/features/auth_net_core/data/models/login_response.dart';
import 'package:michele_library/features/auth_net_core/data/models/net_core_config.dart';

import '../../firebase/data/firestore_mixin.dart';
import '../domain/net_core_auth_repository.dart';

class NetCoreAuthRepositoryImpl extends NetCoreAuthRepository with FirestoreHelp {
  final FirebaseFirestore? _firestore;
  final Dio _dio;
  final String _authUrl;

  NetCoreAuthRepositoryImpl({this._firestore, required this._dio, required this._authUrl});

  @override
  Future<LoginResponse> loginWithCredentials(String email, String password) async {
    try {
      final response = await _dio.post<dynamic>(
        _authUrl,
        data: LoginRequest(email: email, password: password).toJson(),
      );
      return LoginResponse.fromJson(response.data);
    } catch (e) {
      return LoginResponse().copyWith(success: false, errorMessage: e.toString());
    }
  }

  @override
  Future<NetCoreConfig?> readConfig(String path, String doc) {
    if (_firestore != null) {
      return readOne(
        _firestore,
        path,
        NetCoreConfig.fromFirestore,
        (NetCoreConfig elem, options) => elem.toFirestore(),
        doc,
        Source.server,
      );
    } else {
      return Future.value();
    }
  }
}
