import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/translations/generated/lib_localizations.dart';

class SlidableEditDeleteActions extends StatelessWidget {
  final int slidableIndex;
  final bool showEdit;
  final Function(BuildContext)? onPressedEditAction;
  final Function(BuildContext)? onPressedDeleteAction;
  final Widget child;

  const SlidableEditDeleteActions({
    super.key,
    required this.slidableIndex,
    this.showEdit = true,
    this.onPressedEditAction,
    this.onPressedDeleteAction,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return Slidable(
      key: ValueKey(slidableIndex),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          if (showEdit)
            SlidableAction(
              onPressed: onPressedEditAction,
              backgroundColor: Colors.blueGrey,
              foregroundColor: Colors.white,
              icon: Icons.edit_rounded,
              label: localizations.edit,
            ),
          SlidableAction(
            onPressed: onPressedDeleteAction,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete_rounded,
            label: localizations.delete,
          ),
        ],
      ),
      child: child,
    );
  }
}
