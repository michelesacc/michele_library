import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../auth/presentation/provider/auth_provider.dart';
import '../../../core/translations/generated/lib_localizations.dart';
import '../../../core/utils/library_config.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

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
          if (LibraryConfig.useLogin || LibraryConfig.forceLogin) _loginItem(context),
          _privacyItem(context),
          _termsConditionsItem(context),
          _versionItem(context),
        ],
      ),
    );
  }

  Widget _loginItem(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final authState = ref.watch(authStateProvider);
        if (authState.isLoading) {
          return Center(child: CircularProgressIndicator());
        }
        if (authState.value == null) {
          return Column(
            children: [
              Padding(padding: EdgeInsets.all(16), child: Icon(Icons.account_circle_outlined, size: 40)),
              ElevatedButton(
                onPressed: () => context.push('/login'),
                style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                child: Text(MicheleLibLocalizations.of(context)!.force_login, textAlign: TextAlign.center),
              ),
              SizedBox(height: 16),
              Divider(thickness: 2),
            ],
          );
        } else {
          return Column(
            children: [
              Padding(padding: EdgeInsets.all(16), child: Icon(Icons.account_circle_rounded, size: 40)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(MicheleLibLocalizations.of(context)!.welcome),
                  SizedBox(width: 4),
                  Text(
                    authState.value?.email ?? authState.value?.phoneNumber ?? "",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.read(authNotifierProvider.notifier).signOut(),
                style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                child: Text(MicheleLibLocalizations.of(context)!.logout, textAlign: TextAlign.center),
              ),
              SizedBox(height: 16),
              Divider(thickness: 2),
            ],
          );
        }
      },
    );
  }

  Widget _privacyItem(BuildContext context) {
    String languageCode = Localizations.localeOf(context).countryCode?.toLowerCase() ?? "en";
    if (languageCode == "it") {
      languageCode = "-it";
    } else if (languageCode == "es") {
      languageCode = "-es";
    } else {
      languageCode = "";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            MicheleLibLocalizations.of(context)!.privacy,
            style: TextStyle(fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize, fontWeight: .bold),
          ),
        ),
        InkWell(
          onTap: () async {
            Uri url = Uri.parse('https://aitas-it.web.app/privacy$languageCode.html');
            await launchUrl(url, mode: LaunchMode.inAppBrowserView);
          },
          borderRadius: BorderRadius.all(Radius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.privacy_tip_rounded),
                SizedBox(width: 16),
                Expanded(child: Text(MicheleLibLocalizations.of(context)!.read_privacy)),
                SizedBox(width: 16),
                Icon(Icons.arrow_forward_rounded),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _termsConditionsItem(BuildContext context) {
    String languageCode = Localizations.localeOf(context).countryCode?.toLowerCase() ?? "en";
    if (languageCode == "it") {
      languageCode = "-it";
    } else if (languageCode == "es") {
      languageCode = "-es";
    } else {
      languageCode = "";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            MicheleLibLocalizations.of(context)!.terms_and_conditions,
            style: TextStyle(fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize, fontWeight: .bold),
          ),
        ),
        InkWell(
          onTap: () async {
            Uri url = Uri.parse('https://aitas-it.web.app/terms$languageCode.html');
            await launchUrl(url, mode: LaunchMode.inAppBrowserView);
          },
          borderRadius: BorderRadius.all(Radius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.admin_panel_settings_outlined),
                SizedBox(width: 16),
                Expanded(child: Text(MicheleLibLocalizations.of(context)!.read_terms_and_conditions)),
                SizedBox(width: 16),
                Icon(Icons.arrow_forward_rounded),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _versionItem(BuildContext context) {
    return FutureBuilder(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        if (snapshot.data == null) {
          return SizedBox();
        }

        String version = snapshot.data!.version;
        String buildNumber = snapshot.data!.buildNumber;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                MicheleLibLocalizations.of(context)!.version,
                style: TextStyle(fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize, fontWeight: .bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.verified_sharp),
                  SizedBox(width: 16),
                  Expanded(child: Text("$version+$buildNumber")),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
