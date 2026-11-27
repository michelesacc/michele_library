library;

// Core exports
export 'core/routes/library_router.dart';
export 'core/utils/library_config.dart';
export 'features/firebase/presentation/provider/firebase_providers.dart';

// Translations
export 'core/translations/generated/lib_localizations.dart';

// Features (export public pages, models, and providers)
export 'features/auth/presentation/login_page.dart';
export 'features/auth/presentation/provider/auth_provider.dart';
export 'features/user/data/models/firestore_user.dart';
// Add any other screens/models/services that the host app needs