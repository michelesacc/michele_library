import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart' show FirebaseCrashlytics;
import 'package:flutter/foundation.dart' show PlatformDispatcher, kDebugMode;
import 'package:material_ui/material_ui.dart';

class FirebaseUtils {
  static Future<void> initFirebase(FirebaseOptions? options) async {
    try {
      await Firebase.initializeApp(options: options);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static Future<void> initFirebaseWithTools({
    FirebaseOptions? options,
    bool crashlyticsOn = true,
    bool appCheckOn = true,
    String? debugToken,
    String? webSiteKey,
  }) async {
    try {
      await Firebase.initializeApp(options: options);

      if (crashlyticsOn) {
        initCrashlytics();
      }

      if (appCheckOn) {
        await initAppCheck(webSiteKey: webSiteKey, debugToken: debugToken);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static void initCrashlytics() {
    try {
      // Pass all uncaught "fatal" errors from the framework to Crashlytics
      FlutterError.onError = (errorDetails) {
        FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
      };
      // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static Future<void> initAppCheck({String? webSiteKey, String? debugToken}) async {
    try {
      await FirebaseAppCheck.instance.activate(
        // You can also use a `ReCaptchaEnterpriseProvider` provider instance as an argument for `webProvider`
        providerWeb: ((webSiteKey?.trim().isNotEmpty ?? false) || (debugToken?.trim().isNotEmpty ?? false))
            ? (kDebugMode ? WebDebugProvider(debugToken: debugToken) : ReCaptchaEnterpriseProvider(webSiteKey!))
            : null,
        // Default provider for Android is the Play Integrity provider.
        // You can use the "AndroidProvider" enum to choose your preferred provider. Choose from:
        // 1. Debug provider
        // 2. Safety Net provider
        // 3. Play Integrity provider
        providerAndroid: kDebugMode ? AndroidDebugProvider(debugToken: debugToken) : AndroidPlayIntegrityProvider(),
        // Default provider for iOS/macOS is the Device Check provider. You can use the "AppleProvider" enum to choose
        // your preferred provider. Choose from:
        // 1. Debug provider
        // 2. Device Check provider
        // 3. App Attest provider
        // 4. App Attest provider with fallback to Device Check provider
        // (App Attest provider is only available on iOS 14.0+, macOS 14.0+)
        providerApple: kDebugMode ? AppleDebugProvider(debugToken: debugToken) : AppleAppAttestProvider(),
      );

      // Warm up and wait for the App Check token before starting the UI / Firestore listeners
      try {
        final token = await FirebaseAppCheck.instance.getToken(true);
        debugPrint('AppCheck token successfully retrieved: $token');
      } catch (e) {
        debugPrint('AppCheck token fetch error: $e');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
