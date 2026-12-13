import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';
import 'package:michele_library/features/auth_firebase/presentation/provider/auth_provider.dart';

class LoginWidget extends StatelessWidget {
  const LoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return Card(
      margin: EdgeInsets.all(16),
      child: Container(
        margin: EdgeInsets.all(16),
        child: Consumer(
          builder: (context, ref, _) {
            final authState = ref.watch(authStateProvider);
            if (authState.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (authState.value == null) {
              return Column(
                children: [
                  Icon(Icons.account_circle_outlined, size: 40),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.push('/login'),
                    style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                    child: Text(localizations.force_login, textAlign: TextAlign.center),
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
                      Text(localizations.welcome),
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
                    child: Text(localizations.logout, textAlign: TextAlign.center),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
