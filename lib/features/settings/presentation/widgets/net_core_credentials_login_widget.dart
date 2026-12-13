import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:michele_library/core/translations/generated/lib_localizations.dart';
import 'package:michele_library/features/auth_net_core/presentation/provider/net_core_auth_provider.dart';

class NetCoreCredentialsLoginWidget extends StatefulWidget {
  const NetCoreCredentialsLoginWidget({super.key});

  @override
  State<NetCoreCredentialsLoginWidget> createState() => _NetCoreCredentialsLoginWidgetState();
}

class _NetCoreCredentialsLoginWidgetState extends State<NetCoreCredentialsLoginWidget> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _hideAuthError = false;

  // Regular expression for basic email format validation
  final RegExp _emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.all(16),
      child: Container(
        margin: EdgeInsets.all(16),
        child: Consumer(
          builder: (context, ref, _) {
            ref.listen(netCoreAuthNotifierProvider, (previous, next) {
              if (next.value?.success == false && _hideAuthError) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  setState(() => _hideAuthError = false);
                });
              }
            });

            final authState = ref.watch(netCoreAuthNotifierProvider);
            final netCoreAuth = ref.read(netCoreAuthNotifierProvider.notifier);
            if (netCoreAuth.isAuthenticated()) {
              return Column(
                children: [
                  Padding(padding: EdgeInsets.all(16), child: Icon(Icons.account_circle_rounded, size: 40)),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(localizations.welcome),
                      SizedBox(height: 4),
                      Text(netCoreAuth.displayName() ?? "", style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: authState.isLoading ? null : () => netCoreAuth.signOut(),
                    style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                    child: authState.isLoading
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : Text(localizations.logout, textAlign: TextAlign.center),
                  ),
                ],
              );
            } else {
              final errorMessage = authState.value?.errorMessage;
              final authError =
                  (!_hideAuthError &&
                      !authState.isLoading &&
                      authState.value?.success == false &&
                      errorMessage != null &&
                      errorMessage.isNotEmpty)
                  ? localizations.password_email_error
                  : null;

              return Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                child: Column(
                  children: [
                    Icon(Icons.account_circle_outlined, size: 40),
                    SizedBox(height: 16),
                    Text(
                      localizations.account_login,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: Theme.of(context).textTheme.headlineMedium?.fontSize),
                    ),
                    SizedBox(height: 8),
                    Text(localizations.enter_company_credentials, textAlign: TextAlign.center),
                    SizedBox(height: 16),
                    // EMAIL FIELD
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textCapitalization: TextCapitalization.none,
                      autocorrect: false,
                      validator: (val) => _validateEmail(val, localizations),
                      onChanged: authError != null ? (_) => setState(() => _hideAuthError = true) : null,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.email_outlined),
                        hintText: localizations.email_address,
                        errorText: authError,
                        errorMaxLines: 3,
                      ),
                    ),
                    SizedBox(height: 16),
                    // PASSWORD FIELD
                    TextFormField(
                      controller: _passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: _obscurePassword,
                      textCapitalization: TextCapitalization.none,
                      autocorrect: false,
                      enableSuggestions: false,
                      validator: (val) => _validatePassword(val, localizations),
                      onChanged: authError != null ? (_) => setState(() => _hideAuthError = true) : null,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.password_outlined),
                        hintText: localizations.password,
                        errorText: authError,
                        errorMaxLines: 3,
                        suffixIcon: IconButton(
                          icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: authState.isLoading ? null : () => _submitForm(netCoreAuth),
                      style: ElevatedButton.styleFrom(alignment: Alignment.center, padding: EdgeInsets.all(16)),
                      child: authState.isLoading
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : Text(localizations.login, textAlign: TextAlign.center),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }

  String? _validateEmail(String? value, MicheleLibLocalizations localizations) {
    if (value == null || value.trim().isEmpty) {
      return localizations.empty_email_error;
    }
    if (!_emailRegExp.hasMatch(value.trim())) {
      return localizations.invalid_email_error;
    }
    return null;
  }

  String? _validatePassword(String? value, MicheleLibLocalizations localizations) {
    if (value == null || value.isEmpty) {
      return localizations.empty_password_error;
    }
    return null;
  }

  void _submitForm(NetCoreAuthNotifier netCoreAuth) {
    if (_formKey.currentState?.validate() ?? false) {
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      netCoreAuth.loginWithCredentials(email, password);
    }
  }
}
