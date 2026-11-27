import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../features/user/data/models/firestore_user.dart';
import 'user_widget.dart';

class UserDetailPage extends ConsumerWidget {
  final String appBarTitle;
  final FirestoreUser item;

  const UserDetailPage({super.key, required this.appBarTitle, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: Card(
        margin: EdgeInsets.all(16),
        child: EditUserWidget(item: item),
      ),
    );
  }
}
