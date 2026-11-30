import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../auth_firebase/presentation/provider/auth_provider.dart';
import '../../provider/user_provider.dart';
import 'user_widget.dart';

class UserListWidget extends ConsumerWidget {
  final String appBarTitle;

  const UserListWidget({super.key, required this.appBarTitle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authNotifierProvider.notifier);
    if (auth.getCurrentUserUid() == null) {
      return Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: Card(
        margin: EdgeInsets.all(16),
        child: ref
            .watch(usersGetAllProvider)
            .when(
              loading: () => Center(child: CircularProgressIndicator()),
              error: (err, stack) => Container(),
              data: (user) {
                if (user.isEmpty) {
                  return Container();
                } else {
                  return ListView.builder(
                    itemCount: user.length,
                    padding: EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      final item = user[index];

                      return EditUserWidget(
                        currentUserUid: auth.getCurrentUserUid()!,
                        item: item,
                        onTapUser: () => context.push('/user/detail', extra: item),
                      );
                    },
                  );
                }
              },
            ),
      ),
    );
  }
}
