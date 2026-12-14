import 'package:material_ui/material_ui.dart';

import '../../../core/utils/library_config.dart';
import 'widgets/app_version_widget.dart';
import 'widgets/login_widget.dart';
import 'widgets/net_core_credentials_login_widget.dart';
import 'widgets/privacy_widget.dart';
import 'widgets/terms_conditions_widget.dart';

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
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (LibraryConfig.useFirebaseLogin) LoginWidget(),
          if (LibraryConfig.useNetCoreLogin) NetCoreCredentialsLoginWidget(),
          Card(
            margin: EdgeInsets.all(16),
            child: Column(children: [PrivacyWidget(), TermsAndConditionsWidget(), AppVersionWidget()]),
          ),
        ],
      ),
    );
  }
}
