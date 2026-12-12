import 'package:flutter/services.dart' show SystemNavigator;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';
import 'package:michele_library/features/generic/presentation/dialog_utils.dart';

import '../../../core/utils/library_config.dart';
import 'widgets/home_widget.dart';

class HomePage extends StatelessWidget {
  final String appBarTitle;
  final Widget settingPage;

  final ValueNotifier<int> _selectedIndex = ValueNotifier<int>(0);

  HomePage({super.key, required this.appBarTitle, required this.settingPage});

  @override
  Widget build(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, result) async {
        if (didPop) {
          return;
        }
        if (!LibraryConfig.useBottomNavigationBar || _selectedIndex.value == 0) {
          final bool shouldPop = await DialogUtils.showAppExitDialog(context) ?? false;
          if (context.mounted && shouldPop) {
            SystemNavigator.pop();
          }
        } else if (_selectedIndex.value == 1) {
          _selectedIndex.value = 0;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(appBarTitle),
          actions: LibraryConfig.useBottomNavigationBar
              ? null
              : [IconButton(onPressed: () => context.push('/settings'), icon: const Icon(Icons.settings))],
        ),
        body: (LibraryConfig.useBottomNavigationBar)
            ? SafeArea(
                child: ValueListenableBuilder<int>(
                  valueListenable: _selectedIndex,
                  builder: (BuildContext context, int index, Widget? _) {
                    if (index == 0) {
                      return HomeWidget(forceLoginButtonOnPressed: () => _selectedIndex.value = 1);
                    } else {
                      return settingPage;
                    }
                  },
                ),
              )
            : HomeWidget(forceLoginButtonOnPressed: () => context.push('/settings')),
        bottomNavigationBar: (LibraryConfig.useBottomNavigationBar)
            ? ValueListenableBuilder<int>(
                valueListenable: _selectedIndex,
                builder: (BuildContext context, int index, Widget? child) {
                  return NavigationBar(
                    onDestinationSelected: (int index) => _selectedIndex.value = index,
                    selectedIndex: index,
                    destinations: <Widget>[
                      NavigationDestination(
                        selectedIcon: Icon(Icons.home),
                        icon: Icon(Icons.home_outlined),
                        label: localizations.home,
                      ),
                      NavigationDestination(
                        selectedIcon: Icon(Icons.settings),
                        icon: Icon(Icons.settings_outlined),
                        label: localizations.settings,
                      ),
                    ],
                  );
                },
              )
            : null,
      ),
    );
  }
}
