class NetCoreConfigEntity {
  final String netCoreBaseUrl;
  final int? connectTimeoutSeconds;
  final int? receiveTimeoutSeconds;
  final int? sendTimeoutSeconds;
  final String netCoreAuthUrl;
  final String netCoreAuthRefreshUrl;
  final String netCoreClockInOutUrl;
  final String netCoreAttendance;
  final bool getAttendanceAfterLogin;
  final String? netCorePrivacyUrl;
  final String? netCoreTermsAndConditionsUrl;

  const NetCoreConfigEntity({
    required this.netCoreBaseUrl,
    this.connectTimeoutSeconds = 30,
    this.receiveTimeoutSeconds = 15,
    this.sendTimeoutSeconds = 15,
    required this.netCoreAuthUrl,
    required this.netCoreAuthRefreshUrl,
    required this.netCoreClockInOutUrl,
    required this.netCoreAttendance,
    this.getAttendanceAfterLogin = false,
    this.netCorePrivacyUrl,
    this.netCoreTermsAndConditionsUrl,
  });

  @override
  String toString() {
    return 'NetCoreConfig{netCoreBaseUrl: $netCoreBaseUrl, connectTimeoutSeconds: $connectTimeoutSeconds, '
        'receiveTimeoutSeconds: $receiveTimeoutSeconds, sendTimeoutSeconds: $sendTimeoutSeconds, '
        'netCoreAuthUrl: $netCoreAuthUrl, netCoreAuthRefreshUrl: $netCoreAuthRefreshUrl, '
        'netCoreClockInOutUrl: $netCoreClockInOutUrl, netCoreAttendance: $netCoreAttendance,'
        'netCorePrivacyUrl: $netCorePrivacyUrl, netCoreTermsAndConditionsUrl: $netCoreTermsAndConditionsUrl}';
  }
}
