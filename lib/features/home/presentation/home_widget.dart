import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/features/auth_net_core/presentation/provider/net_core_auth_provider.dart';

import '../../../core/translations/generated/lib_localizations.dart';
import '../../../core/utils/library_config.dart';
import '../../auth_firebase/presentation/provider/auth_provider.dart';
import '../../user/presentation/admin/admin_widget.dart';
import '../../user/presentation/provider/user_provider.dart';
import '../../user/presentation/superAdmin/super_admin_widget.dart';

class HomeWidget extends ConsumerWidget {
  final Widget? child;
  final VoidCallback? forceLoginButtonOnPressed;

  const HomeWidget({
    super.key,
    required this.child,
    this.forceLoginButtonOnPressed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (LibraryConfig.forceLogin) {
      if (LibraryConfig.useNetCoreLogin) {
        bool isAuthenticated = ref.watch(isAuthenticatedProvider);
        if (!isAuthenticated) {
          return _forceLoginWidget(context);
        }
      } else if (LibraryConfig.useFirebaseLogin) {
        final auth = ref.read(authNotifierProvider.notifier);
        if (auth.isLoggedOut()) {
          return _forceLoginWidget(context);
        } else if (LibraryConfig.forceAccess) {
          final userAccess = ref.watch(
            userAccessProvider(auth.getCurrentUserUid()!),
          );

          if (userAccess.isLoading) {
            return _progressWidget(context);
          } else if (userAccess.value == null ||
              !(userAccess.value?.isEnabled() ?? false)) {
            return _loggedInForceAccessWidget(context);
          }
          if (userAccess.value?.isSuperAdmin() ?? false) {
            return SuperAdminWidget();
          } else if (userAccess.value?.isAdmin() ?? false) {
            return AdminWidget();
          }
        }
      }
    }

    return (child ?? _placeholderWidget(context));
  }

  Widget _forceLoginWidget(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return Card(
      margin: EdgeInsets.all(16),
      child: Center(
        child: Container(
          margin: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizations.force_login,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.fontSize,
                  ),
                ),
                SizedBox(height: 32),
                ElevatedButton(
                  onPressed: forceLoginButtonOnPressed,
                  style: ElevatedButton.styleFrom(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(16),
                  ),
                  child: Text(localizations.login, textAlign: TextAlign.center),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _progressWidget(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16),
      child: Center(child: CircularProgressIndicator()),
    );
  }

  Widget _loggedInForceAccessWidget(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16),
      child: Center(
        child: Text(
          MicheleLibLocalizations.of(context)!.force_access,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize,
          ),
        ),
      ),
    );
  }

  Widget _placeholderWidget(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16),
      child: Center(
        child: Text(
          LibraryConfig.appTitle,
          style: TextStyle(
            fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize,
            fontWeight: .bold,
          ),
        ),
      ),
    );
  }
}
