import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class CarsListWidget extends ConsumerWidget {
  final String appBarTitle;

  const CarsListWidget({super.key, required this.appBarTitle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: Card(margin: EdgeInsets.all(16), child: Container()),
    );
  }
}
