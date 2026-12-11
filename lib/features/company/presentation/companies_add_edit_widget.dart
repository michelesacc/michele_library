import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/translations/generated/lib_localizations.dart';
import '../domain/entities/company_entity.dart';
import 'provider/company_provider.dart';

class CompanyAddEditWidget extends ConsumerWidget {
  final String appBarTitle;
  final CompanyEntity? value;
  final _companyNameController = TextEditingController();

  CompanyAddEditWidget({super.key, required this.appBarTitle, this.value}) {
    if (value != null) {
      _companyNameController.text = value!.name;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = MicheleLibLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: Card(
        margin: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: EdgeInsets.all(8),
                    child: TextField(
                      controller: _companyNameController,
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: localizations.enter_company_hint,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(16),
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_companyNameController.text.isNotEmpty) {
                          String companyName =
                              "${_companyNameController.text[0].toUpperCase()}${_companyNameController.text.substring(1)}";

                          CompanyEntity object = (value != null)
                              ? value!.copyWith(name: companyName)
                              : CompanyEntity(name: companyName);

                          await ref.read(companyNotifierProvider.notifier).saveCompany(object);

                          if (!context.mounted) return;
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(16),
                      ),
                      child: Text(localizations.save, textAlign: TextAlign.center),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
