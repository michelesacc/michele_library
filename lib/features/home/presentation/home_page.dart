import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/translations/generated/lib_localizations.dart';
import '../../../core/utils/library_config.dart';
import 'home_widget.dart';

class HomePage extends StatelessWidget {
  final String appBarTitle;
  final Widget settingPage;
  final Widget? child;

  final ValueNotifier<int> _selectedIndex = ValueNotifier<int>(0);

  HomePage({super.key, required this.appBarTitle, required this.settingPage, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        actions: LibraryConfig.useBottomNavigationBar
            ? null
            : [IconButton(onPressed: () => context.push('/settings'), icon: const Icon(Icons.settings))],
      ),
      body: (LibraryConfig.useBottomNavigationBar) ? _bottomNavigationBarHomePage(context) : _fullHomePage(context),
      bottomNavigationBar: (LibraryConfig.useBottomNavigationBar) ? _bottomNavigationBar(context) : null,
    );
  }

  Widget _bottomNavigationBarHomePage(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder<int>(
        valueListenable: _selectedIndex,
        builder: (BuildContext context, int index, Widget? _) {
          if (index == 0) {
            return HomeWidget(child: child, forceLoginButtonOnPressed: () => _selectedIndex.value = 1);
          } else {
            return settingPage;
          }
        },
      ),
    );
  }

  Widget _fullHomePage(BuildContext context) {
    return HomeWidget(child: child, forceLoginButtonOnPressed: () => context.push('/settings'));
  }

  Widget _bottomNavigationBar(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return ValueListenableBuilder<int>(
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
    );
  }
}
