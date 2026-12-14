import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';

class DialogUtils {
  static Future<bool?> showLibDialog({
    required BuildContext context,
    required String title,
    required String content,
    String? negativeButton,
    String? positiveButton,
  }) async {
    try {
      return await showDialog<bool>(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            content: Text(content),
            actions: <Widget>[
              if (negativeButton?.trim().isNotEmpty ?? false)
                TextButton(
                  style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.labelLarge),
                  child: Text(negativeButton!),
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                ),
              TextButton(
                style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.labelLarge),
                child: Text(positiveButton ?? MicheleLibLocalizations.of(context)!.ok),
                onPressed: () {
                  Navigator.pop(context, true);
                },
              ),
            ],
          );
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  static Future<bool?> showAppExitDialog(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return showLibDialog(
      context: context,
      title: localizations.warning,
      content: localizations.leave_app_description,
      negativeButton: localizations.never_mind,
      positiveButton: localizations.leave,
    );
  }
}
