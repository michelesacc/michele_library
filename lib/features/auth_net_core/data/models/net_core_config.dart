import 'package:cloud_firestore/cloud_firestore.dart';

class NetCoreConfig {
  /// .NET Core API Base URL
  final String netCoreBaseUrl;

  /// Timeout when opening a request.
  ///
  /// Throws the [DioException] with
  /// [DioExceptionType.connectionTimeout] type when time out.
  ///
  /// `null` or `0` means no timeout limit.
  final int? connectTimeoutSeconds;
  final int? receiveTimeoutSeconds;
  final int? sendTimeoutSeconds;

  /// .NET Core Auth URL
  final String netCoreAuthUrl;

  NetCoreConfig({
    required this.netCoreBaseUrl,
    this.connectTimeoutSeconds = 30,
    this.receiveTimeoutSeconds = 15,
    this.sendTimeoutSeconds = 15,
    required this.netCoreAuthUrl,
  });

  factory NetCoreConfig.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot, SnapshotOptions? options) {
    final data = snapshot.data();
    return NetCoreConfig(netCoreBaseUrl: data?['base'], netCoreAuthUrl: data?['login']);
  }

  Map<String, dynamic> toFirestore() {
    return {"base": netCoreBaseUrl, "login": netCoreAuthUrl};
  }
}
