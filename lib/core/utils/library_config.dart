import 'dart:io';

import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_apple/firebase_ui_oauth_apple.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth_net_core/data/models/net_core_config.dart';
import '../../features/auth_net_core/domain/entities/net_core_config_entity.dart';
import '../../features/auth_net_core/presentation/provider/net_core_auth_provider.dart';

class LibraryConfig {
  /// true to use Firebase
  static late bool useFirebase;

  /// true to use the app's Firebase login screen
  static late bool useFirebaseLogin;

  /// true to use the app's .Net Core login screen
  static late bool useNetCoreLogin;

  /// to configure all the .NET Core parameters
  static late NetCoreConfig? netCoreConfig;

  /// true to use the bottom navigation bar in the home page, if false, Settings Icon will be in the App Bar
  static late bool useBottomNavigationBar;

  /// true to force the user to log in on the app's presentation screen
  static late bool forceLogin;

  /// true to force access to the app only for authorized users after login
  static late bool forceAccess;

  /// `useFirebase` true to use Firebase
  ///
  /// `useFirebaseLogin` true to use the app's Firebase login screen
  ///
  /// `googleClientId` the "clientId" from Firebase to use for the GoogleProvider
  ///
  /// `useNetCoreLogin` true to use the app's .Net Core login screen
  ///
  /// `netCoreConfig` to configure all the .NET Core parameters
  ///
  /// `useBottomNavigationBar` true to use the bottom navigation bar in the home page,
  /// if false, Settings Icon will be in the App Bar. Standard value is true.
  ///
  /// `forceLogin` true to force the user to log in on the app's presentation screen. Standard value is false.
  ///
  /// `forceAccess`true to force access to the app only for authorized users after login. Standard value is false.
  static void initialize({
    bool useFirebase = false,
    required bool useFirebaseLogin,
    String? googleClientId,
    required bool useNetCoreLogin,
    NetCoreConfig? netCoreConfig,
    bool useBottomNavigationBar = true,
    bool forceLogin = false,
    bool forceAccess = false,
  }) {
    LibraryConfig.useFirebase = useFirebase;
    LibraryConfig.useFirebaseLogin = useFirebaseLogin;
    LibraryConfig.useNetCoreLogin = useNetCoreLogin;
    LibraryConfig.netCoreConfig = netCoreConfig;
    LibraryConfig.useBottomNavigationBar = useBottomNavigationBar;
    LibraryConfig.forceLogin = forceLogin;
    LibraryConfig.forceAccess = forceAccess;

    if (useFirebaseLogin) {
      FirebaseUIAuth.configureProviders([
        if (googleClientId?.trim().isNotEmpty ?? false) GoogleProvider(clientId: googleClientId!),
        if (!kIsWeb && Platform.isIOS) AppleProvider(),
      ]);
    }
  }

  /// the App title for the library
  static late String appTitle;

  /// App privacy url
  static late String privacy;

  /// App terms and conditions url
  static late String termsAndConditions;

  /// `appTitle`  the App title for the library
  /// `privacy`  App privacy url
  /// `terms`  App terms and conditions url
  /// `privacyAndTermsLocalized`  App "privacy" and "terms and conditions" urls need languages localization.
  static void setStrings({
    String? appTitle,
    String? privacy,
    String? termsAndConditions,
    BuildContext? privacyAndTermsLocalized,
  }) {
    if (appTitle != null) {
      LibraryConfig.appTitle = appTitle;
    }

    if (privacy?.trim().isEmpty ?? true) {
      privacy = "https://aitas-it.web.app/privacy";
    }

    if (termsAndConditions?.trim().isEmpty ?? true) {
      termsAndConditions = "https://aitas-it.web.app/terms";
    }

    if (privacyAndTermsLocalized != null) {
      String languageCodeDotHtml = Localizations.localeOf(privacyAndTermsLocalized).countryCode?.toLowerCase() ?? "en";
      if (languageCodeDotHtml == "it") {
        languageCodeDotHtml = "-it.html";
      } else if (languageCodeDotHtml == "es") {
        languageCodeDotHtml = "-es.html";
      } else {
        languageCodeDotHtml = ".html";
      }

      privacy = privacy! + languageCodeDotHtml;

      termsAndConditions = termsAndConditions! + languageCodeDotHtml;
    }

    LibraryConfig.privacy = privacy!;

    LibraryConfig.termsAndConditions = termsAndConditions!;
  }

  /// true to show user detail page, if false user configuration will be in the users list. Standard value is false.
  static late bool userDetailsPage;

  /// true to show cars page (example standard call for Firebase Firestore). Standard value is false.
  static late bool showCars;

  /// `userDetailsPage` true to show user detail page,
  /// if false user configuration will be in the users list. Standard value is false.
  ///
  /// `showCars` true to show cars page (example standard call for Firebase Firestore).
  static void setFirestoreConfig({bool userDetailsPage = false, bool showCars = false}) {
    LibraryConfig.userDetailsPage = userDetailsPage;
    LibraryConfig.showCars = showCars;
  }

  /// to configure all the .NET Core parameters
  static void setNetCoreConfig(NetCoreConfig netCoreConfig) {
    LibraryConfig.netCoreConfig = netCoreConfig;
  }

  static Future<NetCoreConfigEntity?> getRemoteNetCoreConfig(
    WidgetRef ref,
    String? netCoreSettingBase,
    String? netCoreSettingPath,
  ) async {
    if (netCoreSettingBase != null && netCoreSettingPath != null) {
      final netCoreConfig = ref
          .read(readNetCoreConfigNotifierProvider.notifier)
          .readNetCoreConfig(netCoreSettingBase, netCoreSettingPath);

      return await netCoreConfig.then(
        onError: (err, stack) {
          debugPrint('NetCoreConfig error: $err\n$stack');
          return null;
        },
        (updatedConfig) {
          debugPrint('NetCoreConfig data received:  ');
          debugPrint(updatedConfig.toString());
          if (updatedConfig != null) {
            LibraryConfig.netCoreConfig = NetCoreConfig(
              netCoreBaseUrl: updatedConfig.netCoreBaseUrl,
              connectTimeoutSeconds: 30,
              receiveTimeoutSeconds: 15,
              sendTimeoutSeconds: 15,
              netCoreAuthUrl: updatedConfig.netCoreAuthUrl,
              netCoreAuthRefreshUrl: updatedConfig.netCoreAuthRefreshUrl,
              netCoreClockInOutUrl: updatedConfig.netCoreClockInOutUrl,
              netCoreAttendance: updatedConfig.netCoreAttendance,
              netCorePrivacyUrl: updatedConfig.netCorePrivacyUrl,
              netCoreTermsAndConditionsUrl: updatedConfig.netCoreTermsAndConditionsUrl,
            );

            LibraryConfig.setStrings(
              privacy: updatedConfig.netCorePrivacyUrl,
              termsAndConditions: updatedConfig.netCoreTermsAndConditionsUrl,
            );

            // Invalidate providers so they pick up the new configuration
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ref.invalidate(netCoreConfigProvider);
              ref.invalidate(netCoreDioProvider);
            });
          }
          return updatedConfig;
        },
      );
    }
    return null;
  }
}
