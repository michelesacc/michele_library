import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';
import 'package:michele_library/core/utils/library_config.dart';
import 'package:url_launcher/url_launcher.dart';

class TermsAndConditionsWidget extends StatelessWidget {
  const TermsAndConditionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            localizations.terms_and_conditions,
            style: TextStyle(fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize, fontWeight: .bold),
          ),
        ),
        InkWell(
          onTap: () async {
            Uri url = Uri.parse(LibraryConfig.termsAndConditions);
            await launchUrl(url, mode: LaunchMode.inAppBrowserView);
          },
          borderRadius: BorderRadius.all(Radius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.admin_panel_settings_outlined),
                SizedBox(width: 16),
                Expanded(child: Text(localizations.read_terms_and_conditions)),
                SizedBox(width: 16),
                Icon(Icons.arrow_forward_rounded),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
