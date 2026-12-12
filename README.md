# michele_library

A modular, reusable Flutter core library developed by Michele for rapid multi-project development. 
It encapsulates foundational architecture, authentication workflows, role-based access control (RBAC), 
Firestore integration, declarative routing with GoRouter, internationalization, and common UI layouts.

---

## 🚀 Key Features

- **🔐 Dual Authentication Support**:
  - **Firebase**: Out-of-the-box support for Firebase Auth & Firebase UI Auth with Native Google & Apple Sign-In.
  - **.NET Core**: Complete implementation for custom .NET Core backend authentication, including JWT token management and secure storage.
  - Automatic synchronization of authenticated users to Cloud Firestore (`FirestoreUser`).

- **🛡️ Role-Based Access Control (RBAC)**:
  - Granular permissions with standard, Admin (`access: 33`), and SuperAdmin (`access: 99`) roles via `EnabledFirestoreUser`.
  - Configurable access gating (`forceLogin`, `forceAccess`) to safeguard application features for authorized users.

- **🗺️ Integrated Navigation (`LibraryRouter`)**:
  - Declarative routing powered by `go_router`.
  - Built-in routes for Home, Settings, Login, User Management, Companies, and Cars.
  - Support for extending routes with custom `newRouteBase` list from host applications.

- **⚡ State Management with Riverpod**:
  - Modern reactive architecture powered by `flutter_riverpod` and `riverpod_annotation` code generation.
  - Pre-wired providers for Auth, Firestore Users, Company management, and Firebase instances.

- **🌐 Multi-Language Support (i18n)**:
  - Localized with `flutter_localizations` & `intl`.
  - Pre-translated out-of-the-box for **English (`en`)**, **Italian (`it`)**, and **Spanish (`es`)**.

- **🎨 Adaptive UI & Settings**:
  - Reusable layout templates: NavigationBar, Cards, Slidable actions (`flutter_slidable`), and detail sheets.
  - Pre-built `SettingsPage` featuring dynamic app version retrieval via `package_info_plus`, account management, and in-app legal/privacy viewers.

---

## 📦 Architecture Overview

```text
lib/
├── core/
│   ├── routes/        # LibraryRouter with pre-configured GoRouter routes
│   └── utils/         # LibraryConfig global initialization and flags
├── features/
│   ├── auth/          # Firebase Auth, sign-in flows & Riverpod auth providers
│   ├── auth_net_core/ # .NET Core backend authentication, JWT handling & secure storage
│   ├── car/           # Reusable car management presentation & widgets
│   ├── company/       # Company data models, repositories, and UI widgets
│   ├── firebase/      # Core Firestore mixins and providers
│   ├── generic/       # Shared reusable UI components (e.g. SlidableEditDeleteActions)
│   ├── home/          # Adaptive Home container supporting BottomNavigation or full view
│   ├── settings/      # Legal, Version, Privacy, and Account Settings
│   └── user/          # User profiling, RBAC logic (Admin / SuperAdmin) & Firestore persistence
└── translations/      # ARB files & generated localizations (EN, IT, ES)
```

---

## 🛠️ Getting Started

### 1. Prerequisites

Ensure your host project meets the following requirements:

- **Dart SDK**: `>= 3.14.0`
- **Flutter SDK**: `>= 3.50.1`
- **Firebase configured**: Run `flutterfire configure` in your host project to set up `DefaultFirebaseOptions`.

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

### 1. Initialize `LibraryConfig`

Configure the library flags in your `main()` before launching the app:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:michele_library/michele_library.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 2. Set App Title and configure library behavior
  LibraryConfig.setStrings("My App Title");
  LibraryConfig.initialize(
    useFirebase: true,
    useFirebaseLogin: true,
    useNetCoreLogin: false,           // Set to true to use .NET Core backend instead of Firebase
    netCoreConfig: null,              // Configuration for .NET Core backend (URLs, etc.)
    forceLogin: true,                 // Prompts login screen before accessing content
    forceAccess: true,                // Restricts home view to authorized users (Admin/SuperAdmin)
    useBottomNavigationBar: true,     // Bottom navigation with Home and Settings tabs
    userDetailsPage: true,
    showCars: false,                  // Toggle cars management module
    googleClientId: "YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com", // Optional
  );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
```

### 2. Configure `MaterialApp.router` with `LibraryRouter`

Plug `LibraryRouter` directly into your `MaterialApp.router`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:michele_library/michele_library.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Instantiate LibraryRouter with your custom HomeWidget and extra routes
    final libraryRouter = LibraryRouter(
      homeWidget: const Center(
        child: Text("Welcome to my custom dashboard!"),
      ),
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

---

## ⚙️ Configuration Reference

| Option | Type | Default | Description |
|---|---|---|---|
| `appTitle` | `String` | - | Global application title used across AppBars and headers. Set via `LibraryConfig.setStrings()`. |
| `useFirebase` | `bool` | `false` | Enables Firebase core services throughout the library. |
| `useFirebaseLogin` | `bool` | *Required* | Enables Firebase UI authentication flows. |
| `useNetCoreLogin` | `bool` | *Required* | Enables custom .NET Core backend authentication. |
| `netCoreConfig` | `NetCoreConfig?` | `null` | Configuration object containing base URLs and auth endpoints for .NET Core. |
| `forceLogin` | `bool` | `false` | Shows a forced login gate on the home screen if the user is unauthenticated. |
| `forceAccess` | `bool` | `false` | Verifies whether the logged-in user is enabled in Firestore and routes to Admin/SuperAdmin dashboards. |
| `useBottomNavigationBar` | `bool` | `true` | Embeds a bottom navigation bar switching between Home and Settings. |
| `userDetailsPage` | `bool` | `true` | Allows navigating to user detail and edit views. |
| `showCars` | `bool` | `false` | Displays the vehicle / fleet management section for admins. |
| `googleClientId` | `String?` | `null` | Client ID passed to Google Sign-In provider configuration. |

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