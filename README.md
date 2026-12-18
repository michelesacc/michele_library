# michele_library

A modular, reusable Flutter core library developed by Michele for rapid multi-project development across mobile, web, and desktop (including macOS). It encapsulates Clean Architecture feature modules, dual authentication (Firebase & .NET Core), role-based access control (RBAC), geolocation, .NET Core attendance APIs, declarative routing with GoRouter, internationalization, and shared UI utilities.

---

## 🚀 Key Features

- **🔐 Dual Authentication & Secure Token Storage**:
  - **Firebase (`auth_firebase`)**: Out-of-the-box support for Firebase Auth & Firebase UI Auth with Google Sign-In and Apple Sign-In, plus automatic user synchronization to Cloud Firestore (`FirestoreUser` / `UserEntity`).
  - **.NET Core (`auth_net_core`)**: Complete JWT authentication workflow with `NetCoreCredentialsLoginWidget`, a pre-configured `Dio` client (`netCoreDioProvider`), automatic 401 token refresh & request retry via `AuthInterceptorImpl`, and encrypted token persistence via `flutter_secure_storage` (configured for Android, iOS, and macOS Keychain).
  - **Remote Configuration**: Dynamically fetch and apply `.NET Core` endpoints and legal URLs from Cloud Firestore via `LibraryConfig.getRemoteNetCoreConfig()`.

- **📍 Geolocation (`geolocation`)**:
  - Clean Architecture location service powered by `geolocator` (`geolocationNotifierProvider`).
  - Automated GPS service and runtime permission checks with typed `sealed` error handling (`GeolocationException`: `LocationServiceDisabledException`, `LocationPermissionDeniedException`, `LocationPermissionPermanentlyDeniedException`, `LocationFetchException`).
  - `GeolocationEntity` with coordinates, accuracy, speed, mock detection, and localized timestamp formatting.

- **🏢 .NET Core Attendance & Clock-In/Out (`net_core_calls`)**:
  - Geolocation-aware clock-in/clock-out requests (`netCoreClockInOutNotifierProvider`) with optional notes.
  - Attendance history and daily summary retrieval (`netCoreAttendanceNotifierProvider` & `NetCoreAttendanceResultEntity`) with automatic total hours calculation and overnight record tracking.

- **🔥 Firebase Suite & Tooling (`firebase`)**:
  - `FirebaseUtils` for one-call setup of Firebase Core, Crashlytics (`FlutterError` & `PlatformDispatcher` fatal error capture), and App Check (Play Integrity, Apple App Attest, ReCaptchaV3, and debug token support).
  - Reusable `FirestoreMixin` and Riverpod Firebase instances (`firebase_providers.dart`).

- **🛡️ Role-Based Access Control (RBAC)**:
  - Granular permissions with standard, Admin (`access: 33`), and SuperAdmin (`access: 99`) roles via `EnabledFirestoreUser`.
  - Configurable access gating (`forceLogin`, `forceAccess`) in `HomeWidget` to protect routes and render role-specific dashboards (`AdminWidget`, `SuperAdminWidget`).

- **🗺️ Integrated Navigation (`LibraryRouter`)**:
  - Declarative routing powered by `go_router`.
  - Built-in routes for `/` (`HomePage`), `/settings`, `/login`, `/user` (and `/user/detail`), `/cars`, and `/company` (and `/company/add`).
  - Host apps can override existing paths (e.g. `/`) or append custom routes using `newRouteBase`.

- **⚡ State Management with Riverpod**:
  - Modern reactive Clean Architecture powered by `flutter_riverpod` and `riverpod_annotation` code generation.

- **🌐 Multi-Language Support (i18n)**:
  - Localized with `flutter_localizations` & `intl`.
  - Built-in translations for **English (`en`)**, **Italian (`it`)**, and **Spanish (`es`)**.

- **🎨 Adaptive UI & Utilities (`generic`, `home`, `settings`)**:
  - `HomePage` with optional `NavigationBar` or AppBar settings navigation, plus `PopScope` exit confirmation.
  - Modular `SettingsPage` combining authentication cards (`LoginWidget` / `NetCoreCredentialsLoginWidget`), localized Privacy Policy & Terms links (`PrivacyWidget`, `TermsConditionsWidget`), and dynamic app version display (`AppVersionWidget`).
  - Shared `DateUtils` (Italian timezone/DST conversion and duration formatting), `DialogUtils` (`showLibDialog`, `showAppExitDialog`), and `SlidableEditDeleteActions`.

---

## 📦 Architecture Overview

```text
lib/
├── core/
│   ├── routes/          # LibraryRouter with pre-configured & overridable GoRouter routes
│   ├── translations/    # ARB files & generated localizations (EN, IT, ES)
│   └── utils/           # LibraryConfig global initialization, strings & remote config
├── features/
│   ├── auth_firebase/   # Firebase Auth, sign-in flows & Riverpod auth providers
│   ├── auth_net_core/   # .NET Core auth, Dio interceptor, JWT refresh & secure storage
│   ├── car/             # Reusable car management presentation & widgets
│   ├── company/         # Company entities, models, repositories & CRUD widgets
│   ├── firebase/        # FirebaseUtils (Crashlytics/App Check), FirestoreMixin & providers
│   ├── generic/         # DateUtils, DialogUtils & shared widgets (SlidableEditDeleteActions)
│   ├── geolocation/     # Geolocator repository, typed exceptions & Riverpod provider
│   ├── home/            # HomePage (NavigationBar + PopScope) & HomeWidget access gating
│   ├── net_core_calls/  # .NET Core clock-in/out & attendance API calls and providers
│   ├── settings/        # Modular SettingsPage & account/legal/version widgets
│   └── user/            # User entities, RBAC logic (Admin / SuperAdmin) & Firestore persistence
└── michele_library.dart # Public library barrel exports
```

---

## 🛠️ Getting Started

### 1. Prerequisites

Ensure your host project meets the following requirements:

- **Dart SDK**: `>= 3.14.3`
- **Flutter SDK**: `>= 3.50.3`
- **Firebase configured** *(if `useFirebase: true`)*: Run `flutterfire configure` in your host project to generate `firebase_options.dart`.
- **Platform Permissions** *(if using Geolocation or Secure Storage)*:
  - Configure Android (`ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION`) and iOS/macOS (`NSLocationWhenInUseUsageDescription`, Keychain sharing as needed).

### 2. Add Dependency

Add `michele_library` to your host project's `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^3.5.0

  michele_library:
    path: ../michele_library # Or git repository URL / hosted path
```

Then fetch the packages:

```bash
flutter pub get
```

---

## 💻 Usage & Integration

### 1. Initialize Firebase, `TokenStorage`, and `LibraryConfig`

Configure Firebase (via `FirebaseUtils`), load cached tokens (if using `.NET Core`), and initialize `LibraryConfig` in `main()`:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:michele_library/michele_library.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Firebase with Crashlytics & App Check (optional)
  await FirebaseUtils.initFirebaseWithTools(
    options: DefaultFirebaseOptions.currentPlatform,
    crashlyticsOn: true,
    appCheckOn: true,
  );

  // 2. Preload .NET Core tokens into memory cache (if using useNetCoreLogin)
  final tokenStorage = TokenStorageRepositoryImpl();
  await tokenStorage.init();

  // 3. Configure strings & library behavior
  LibraryConfig.setStrings(appTitle: "My App Title");
  LibraryConfig.setFirestoreConfig(
    userDetailsPage: true,
    showCars: false,
  );
  LibraryConfig.initialize(
    useFirebase: true,
    useFirebaseLogin: false,
    useNetCoreLogin: true,
    netCoreConfig: NetCoreConfig(
      netCoreBaseUrl: "https://api.example.com",
      netCoreAuthUrl: "/auth/login",
      netCoreAuthRefreshUrl: "/auth/refresh",
      netCoreClockInOutUrl: "/attendance/clock",
      netCoreAttendance: "/attendance",
      getAttendanceAfterLogin: true,
    ),
    useBottomNavigationBar: true, // Bottom navigation with Home and Settings tabs
    forceLogin: true,             // Prompts login screen before accessing content
    forceAccess: false,           // Restricts Firebase home view to enabled users
  );

  runApp(
    ProviderScope(
      overrides: [
        tokenStorageProvider.overrideWithValue(tokenStorage),
      ],
      child: const MyApp(),
    ),
  );
}
```

> **Tip:** You can also load `NetCoreConfig` dynamically from Firestore after app startup using `LibraryConfig.getRemoteNetCoreConfig(ref, collectionPath, documentId)`.

### 2. Configure `MaterialApp.router` with `LibraryRouter`

Plug `LibraryRouter` into your `MaterialApp.router`. You can pass custom routes—or override built-in ones like `/`—via `newRouteBase`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:michele_library/michele_library.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final libraryRouter = LibraryRouter(
      newRouteBase: [
        GoRoute(
          path: '/custom-route',
          builder: (context, state) => const Scaffold(
            body: Center(child: Text("Custom App Page")),
          ),
        ),
      ],
    );

    return MaterialApp.router(
      title: LibraryConfig.appTitle,
      routerConfig: libraryRouter.router,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      localizationsDelegates: MicheleLibLocalizations.localizationsDelegates,
      supportedLocales: MicheleLibLocalizations.supportedLocales,
    );
  }
}
```

### 3. Using Geolocation & .NET Core Providers

```dart
// Fetch current GPS coordinates with typed error handling
try {
  final position = await ref.read(geolocationNotifierProvider.notifier).getCurrentLocation();
  if (position != null) {
    await ref
        .read(netCoreClockInOutNotifierProvider.notifier)
        .clockInOut(true, position, 'Starting shift');
  }
} on GeolocationException catch (e) {
  debugPrint('Location error: ${e.message}');
}
```

---

## ⚙️ Configuration Reference

### `LibraryConfig.initialize(...)`

| Option | Type | Default | Description |
|---|---|---|---|
| `useFirebase` | `bool` | `false` | Enables Firebase core/Firestore services across the library. |
| `useFirebaseLogin` | `bool` | *Required* | Enables Firebase UI authentication flows (`GoogleProvider`, `AppleProvider`). |
| `googleClientId` | `String?` | `null` | Firebase client ID passed to `GoogleProvider`. |
| `useNetCoreLogin` | `bool` | *Required* | Enables custom .NET Core credentials authentication and JWT storage. |
| `netCoreConfig` | `NetCoreConfig?` | `null` | Base URL, timeouts, API endpoints, and legal URLs for the .NET Core backend. |
| `useBottomNavigationBar` | `bool` | `true` | Embeds a bottom `NavigationBar` switching between Home and Settings (otherwise places Settings icon in the AppBar). |
| `forceLogin` | `bool` | `false` | Shows a forced login gate on the home screen if the user is unauthenticated. |
| `forceAccess` | `bool` | `false` | Verifies whether a Firebase user is enabled in Firestore and routes to Admin/SuperAdmin dashboards. |

### `LibraryConfig.setStrings(...)` & `LibraryConfig.setFirestoreConfig(...)`

| Method / Option | Type | Default | Description |
|---|---|---|---|
| `setStrings(appTitle)` | `String?` | - | Global application title used across AppBars and placeholders. |
| `setStrings(privacy)` | `String?` | Default URL | Custom privacy policy URL. |
| `setStrings(termsAndConditions)` | `String?` | Default URL | Custom terms & conditions URL. |
| `setStrings(privacyAndTermsLocalized)` | `BuildContext?` | `null` | Appends locale suffix (`-it.html`, `-es.html`, `.html`) to legal URLs. |
| `setFirestoreConfig(userDetailsPage)` | `bool` | `false` | Enables navigating to the dedicated `UserDetailPage`. |
| `setFirestoreConfig(showCars)` | `bool` | `false` | Displays the vehicle / fleet management section for admins. |

---

## 🧑‍💻 Development & Code Generation

When modifying Riverpod annotations, models, or localization ARB files within this package:

```bash
# Generate localized messages
flutter gen-l10n

# Run build_runner for Riverpod providers
dart run build_runner build -d
```

---

## 📄 License

Apache License 2.0. All rights reserved © Michele Saccomanno.
