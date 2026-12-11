import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/translations/generated/lib_localizations.dart';
import '../../features/auth_firebase/presentation/login_page.dart';
import '../../features/car/presentation/cars_list_widget.dart';
import '../../features/company/domain/entities/company_entity.dart';
import '../../features/company/presentation/companies_add_edit_widget.dart';
import '../../features/company/presentation/companies_list_widget.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/settings/presentation/settings_page.dart';
import '../../features/user/domain/entities/user_entity.dart';
import '../../features/user/presentation/superAdmin/edit_user/user_detail_page.dart';
import '../../features/user/presentation/superAdmin/edit_user/users_list_widget.dart';
import '../utils/library_config.dart';

class LibraryRouter {
  final Widget? homeWidget;
  final Widget? settingPage;
  final List<GoRoute>? newRouteBase;

  LibraryRouter({this.homeWidget, this.settingPage, this.newRouteBase});

  GoRouter get router => _router;

  /// The route configuration.
  GoRouter get _router {
    List<GoRoute> routes = <GoRoute>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return HomePage(
            appBarTitle: LibraryConfig.appTitle,
            settingPage: settingPage ?? const SettingsPage(),
            child: homeWidget,
          );
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (BuildContext context, GoRouterState state) {
          return SettingsPage(appBarTitle: MicheleLibLocalizations.of(context)!.settings);
        },
      ),
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) {
          return LoginPage(appBarTitle: LibraryConfig.appTitle);
        },
      ),
      GoRoute(
        path: '/user',
        builder: (BuildContext context, GoRouterState state) {
          return UserListWidget(appBarTitle: MicheleLibLocalizations.of(context)!.user_list);
        },
        routes: [
          GoRoute(
            path: '/detail',
            builder: (BuildContext context, GoRouterState state) {
              UserEntity user = state.extra as UserEntity;
              return UserDetailPage(appBarTitle: MicheleLibLocalizations.of(context)!.edit, item: user);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/cars',
        builder: (BuildContext context, GoRouterState state) {
          return CarsListWidget(appBarTitle: MicheleLibLocalizations.of(context)!.car_list);
        },
      ),
      GoRoute(
        path: '/company',
        builder: (BuildContext context, GoRouterState state) {
          String? companyId = state.extra != null ? state.extra as String : null;
          return CompanyListWidget(appBarTitle: MicheleLibLocalizations.of(context)!.company_up, companyId: companyId);
        },
        routes: [
          GoRoute(
            path: '/add',
            builder: (BuildContext context, GoRouterState state) {
              CompanyEntity? company = state.extra != null ? state.extra as CompanyEntity : null;
              String title = MicheleLibLocalizations.of(context)!.company;
              return CompanyAddEditWidget(
                appBarTitle: MicheleLibLocalizations.of(context)!.add_a_new(title),
                value: company,
              );
            },
          ),
        ],
      ),
    ];

    if (newRouteBase != null && newRouteBase!.isNotEmpty) {
      for (GoRoute newRoute in newRouteBase!) {
        routes.removeWhere((route) => route.path == newRoute.path);
      }

      routes.addAll(newRouteBase!);
    }

    return GoRouter(initialLocation: '/', routes: routes);
  }
}
