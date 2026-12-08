import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/translations/generated/lib_localizations.dart';
import '../../../../core/utils/library_config.dart';

class SuperAdminWidget extends StatelessWidget {
  const SuperAdminWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return Card(
      margin: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(8),
                  child: ElevatedButton(
                    onPressed: () => context.push('/user'),
                    style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                    child: Text(localizations.user_list, textAlign: TextAlign.center),
                  ),
                ),
              ),
            ],
          ),
          if (LibraryConfig.showCars)
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(8),
                    child: ElevatedButton(
                      onPressed: () => context.push('/cars'),
                      style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                      child: Text(localizations.car_list, textAlign: TextAlign.center),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
