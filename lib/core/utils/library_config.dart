import 'dart:io';

import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_apple/firebase_ui_oauth_apple.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/foundation.dart';

class LibraryConfig {
  /// the App title for the library
  static late String appTitle;

  /// true to use the app's login screen
  static late bool useLogin;

  /// true to use the bottom navigation bar in the presentation page
  static late bool useBottomNavigationBar;

  /// true to force the user to log in on the app's presentation screen
  static late bool forceLogin;

  /// true to force access to the app only for authorized users
  static late bool forceAccess;

  /// true to show a detail page for the user
  static late bool userDetailsPage;

  /// true to show cars page
  static late bool showCars;

  /// `useLogin` true to use the app's login screen.
  ///
  /// `forceLogin` true to force the user to log in on the app's presentation screen. Standard value is false.
  ///
  /// `forceAccess` true to force access to the app only for authorized users. Standard value is false.
  ///
  /// `showCars` true to show cars page.
  static void initialize({
    required bool useLogin,
    String? googleClientId,
    bool useBottomNavigationBar = true,
    bool forceLogin = false,
    bool forceAccess = false,
    bool userDetailsPage = true,
    bool showCars = false,
  }) {
    LibraryConfig.useLogin = useLogin;
    LibraryConfig.useBottomNavigationBar = useBottomNavigationBar;
    LibraryConfig.forceLogin = forceLogin;
    LibraryConfig.forceAccess = forceAccess;
    LibraryConfig.userDetailsPage = userDetailsPage;
    LibraryConfig.showCars = showCars;

    if (useLogin || forceLogin) {
      FirebaseUIAuth.configureProviders([
        if (googleClientId?.trim().isNotEmpty ?? false) GoogleProvider(clientId: googleClientId!),
        if (!kIsWeb && Platform.isIOS) AppleProvider(),
      ]);
    }
  }

  /// `appTitle`  the App title for the library
  static void setStrings(String appTitle) {
    LibraryConfig.appTitle = appTitle;
  }
}
