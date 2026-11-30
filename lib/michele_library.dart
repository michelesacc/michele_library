library;

// Core exports
export 'core/routes/library_router.dart';

// Translations
export 'core/translations/generated/lib_localizations.dart';
export 'core/utils/library_config.dart';

// Features (export public pages, models, and providers)
export 'features/auth_firebase/presentation/login_page.dart';
export 'features/auth_firebase/presentation/provider/auth_provider.dart';
export 'features/auth_net_core/presentation/provider/net_core_auth_provider.dart';
export 'features/firebase/presentation/provider/firebase_providers.dart';
export 'features/user/data/models/firestore_user.dart';

// Add any other screens/models/services that the host app needs
