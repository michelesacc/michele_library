class NetCoreConfigEntity {
  final String netCoreBaseUrl;
  final int? connectTimeoutSeconds;
  final int? receiveTimeoutSeconds;
  final int? sendTimeoutSeconds;
  final String netCoreAuthUrl;
  final String netCoreAuthRefreshUrl;
  final String? netCorePrivacyUrl;
  final String? netCoreTermsAndConditionsUrl;

  const NetCoreConfigEntity({
    required this.netCoreBaseUrl,
    this.connectTimeoutSeconds = 30,
    this.receiveTimeoutSeconds = 15,
    this.sendTimeoutSeconds = 15,
    required this.netCoreAuthUrl,
    required this.netCoreAuthRefreshUrl,
    this.netCorePrivacyUrl,
    this.netCoreTermsAndConditionsUrl,
  });
}
