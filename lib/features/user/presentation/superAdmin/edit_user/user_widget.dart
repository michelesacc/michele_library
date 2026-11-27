import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/library_config.dart';
import '../../../../../core/translations/generated/lib_localizations.dart';
import '../../../data/models/firestore_user.dart';
import '../../provider/user_provider.dart';

class EditUserWidget extends ConsumerWidget {
  final String? currentUserUid;
  final FirestoreUser item;
  final Function()? onTapUser;

  const EditUserWidget({super.key, this.currentUserUid, required this.item, this.onTapUser});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (item.uid == null || item.uid == currentUserUid) {
      return Container();
    }

    final userAsync = ref.watch(userAccessProvider(item.uid!));

    return userAsync.when(
      loading: () => const CircularProgressIndicator(),
      error: (err, stack) => Container(),
      data: (user) {
        FirestoreUser value = item.copyWith(company: user?.company);

        if (LibraryConfig.userDetailsPage) {
          return Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTapUser,
              child: Container(
                margin: EdgeInsets.all(16),
                child: Row(children: [Expanded(child: Text(value.email ?? value.phoneNumber ?? value.uid ?? ""))]),
              ),
            ),
          );
        } else {
          bool isUserEnabled = (user?.isEnabled() ?? false);
          bool isUserAdminOrSuperAdmin = (user?.isAdmin() ?? false) || (user?.isSuperAdmin() ?? false);

          return Card(
            clipBehavior: Clip.antiAlias,
            color: isUserEnabled ? (isUserAdminOrSuperAdmin ? null : Colors.yellow.shade100) : Colors.red.shade100,
            child: InkWell(
              onTap: onTapUser,
              child: Container(
                margin: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(child: Text(value.email ?? value.phoneNumber ?? value.uid ?? "")),
                    SizedBox(width: 4),
                    Column(
                      children: [
                        Text(
                          MicheleLibLocalizations.of(context)!.enable_user,
                          style: TextStyle(fontSize: Theme.of(context).textTheme.bodySmall?.fontSize),
                        ),
                        Switch(
                          value: isUserEnabled,
                          onChanged: (bool newValue) {
                            if (newValue) {
                              ref.read(userNotifierProvider.notifier).enableUser(value);
                            } else {
                              ref.read(userNotifierProvider.notifier).disableUser(value);
                            }
                          },
                        ),
                      ],
                    ),
                    SizedBox(width: 4),
                    Column(
                      children: [
                        Text(
                          MicheleLibLocalizations.of(context)!.admin,
                          style: TextStyle(fontSize: Theme.of(context).textTheme.bodySmall?.fontSize),
                        ),
                        Switch(
                          value: isUserAdminOrSuperAdmin,
                          onChanged: (bool newValue) {
                            if (newValue) {
                              ref.read(userNotifierProvider.notifier).makeAdminUser(value);
                            } else {
                              ref.read(userNotifierProvider.notifier).enableUser(value);
                            }
                          },
                        ),
                      ],
                    ),
                    if (LibraryConfig.showCars) SizedBox(width: 4),
                    if (LibraryConfig.showCars)
                      ElevatedButton(
                        onPressed: () async {
                          String? company = await context.push('/company', extra: user?.company);

                          FirestoreUser value = item.copyWith(company: company);

                          if (isUserAdminOrSuperAdmin) {
                            ref.read(userNotifierProvider.notifier).makeAdminUser(value);
                          } else if (isUserEnabled) {
                            ref.read(userNotifierProvider.notifier).enableUser(value);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (user?.company?.trim().isNotEmpty ?? false) ? Colors.green.shade100 : null,
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(16),
                        ),
                        child: Text(
                          (user?.company?.trim().isNotEmpty ?? false)
                              ? MicheleLibLocalizations.of(context)!.company_up
                              : MicheleLibLocalizations.of(context)!.add_company,
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
