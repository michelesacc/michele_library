import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'provider/auth_provider.dart';
import '../../user/presentation/provider/user_provider.dart';
import '../../../core/translations/generated/lib_localizations.dart';

class LoginPage extends StatelessWidget {
  final String appBarTitle;

  const LoginPage({super.key, required this.appBarTitle});

  @override
  Widget build(BuildContext context) {
    return Localizations(
      locale: Localizations.localeOf(context),
      delegates: MicheleLibLocalizations.localizationsDelegates,
      child: Scaffold(
        appBar: AppBar(title: Text(appBarTitle)),
        body: Consumer(
          builder: (context, ref, _) {
            if (ref.read(authNotifierProvider.notifier).isLoggedOut()) {
              return SignInScreen(
                showAuthActionSwitch: false,
                actions: [
                  AuthStateChangeAction<UserCreated>((context, state) {
                    if (state.credential.user != null) {
                      ref.read(userNotifierProvider.notifier).createUser(state.credential.user!);
                    }

                    context.go("/");
                  }),
                  AuthStateChangeAction<SignedIn>((context, state) {
                    if (state.user != null) {
                      ref.read(userNotifierProvider.notifier).createUser(state.user!);
                    }

                    context.go("/");
                  }),
                ],
              );
            } else {
              return ProfileScreen(
                actions: [
                  SignedOutAction((context) {
                    context.go("/");
                  }),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
