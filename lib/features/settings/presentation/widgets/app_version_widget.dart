import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppVersionWidget extends StatelessWidget {
  const AppVersionWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
