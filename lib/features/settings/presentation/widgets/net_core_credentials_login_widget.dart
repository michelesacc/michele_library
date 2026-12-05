import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';

class NetCoreCredentialsLoginWidget extends StatelessWidget {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  NetCoreCredentialsLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        return Container(
          margin: EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(Icons.account_circle_outlined, size: 40),
              SizedBox(height: 16),
              Text(
                MicheleLibLocalizations.of(context)!.account_login,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: Theme.of(context).textTheme.headlineMedium?.fontSize),
              ),
              SizedBox(height: 8),
              Text(MicheleLibLocalizations.of(context)!.enter_company_credentials, textAlign: TextAlign.center),
              SizedBox(height: 16),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email_outlined),
                  hintText: MicheleLibLocalizations.of(context)!.email_address,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                keyboardType: TextInputType.visiblePassword,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.password_outlined),
                  hintText: MicheleLibLocalizations.of(context)!.password,
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  //ref.read(netCoreAuthNotifierProvider.notifier).loginWithCredentials("saccomannomichele@gmail.com", "Casciotta0!")
                },
                style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                child: Text(MicheleLibLocalizations.of(context)!.login, textAlign: TextAlign.center),
              ),
            ],
          ),
        );
      },
    );
  }
}
