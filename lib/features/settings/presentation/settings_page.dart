import 'package:material_ui/material_ui.dart';
import 'package:michele_library/features/settings/presentation/widgets/app_version_widget.dart';
import 'package:michele_library/features/settings/presentation/widgets/login_widget.dart';
import 'package:michele_library/features/settings/presentation/widgets/net_core_credentials_login_widget.dart';
import 'package:michele_library/features/settings/presentation/widgets/privacy_widget.dart';
import 'package:michele_library/features/settings/presentation/widgets/terms_conditions_widget.dart';

import '../../../core/utils/library_config.dart';

class SettingsPage extends StatelessWidget {
  final String? appBarTitle;

  const SettingsPage({super.key, this.appBarTitle});

  @override
  Widget build(BuildContext context) {
    return (appBarTitle?.trim().isNotEmpty ?? false)
        ? Scaffold(
            appBar: AppBar(title: Text(appBarTitle!)),
            body: _content(context),
          )
        : _content(context);
  }

  Widget _content(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16),
      child: Column(
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (LibraryConfig.useFirebaseLogin) LoginWidget(),
                  if (LibraryConfig.useNetCoreLogin) NetCoreCredentialsLoginWidget(),
                  if (LibraryConfig.useFirebaseLogin || LibraryConfig.useNetCoreLogin) Divider(thickness: 2),
                  PrivacyWidget(),
                  TermsAndConditionsWidget(),
                  AppVersionWidget(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
