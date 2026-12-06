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
    required this.connectTimeoutSeconds,
    required this.receiveTimeoutSeconds,
    required this.sendTimeoutSeconds,
    required this.netCoreAuthUrl,
  });
}
