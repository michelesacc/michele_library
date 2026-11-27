import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../generic/presentation/widgets/slidable_edit_delete_actions.dart';
import 'provider/company_provider.dart';

class CompanyListWidget extends ConsumerStatefulWidget {
  final String appBarTitle;
  final String? companyId;

  const CompanyListWidget({super.key, required this.appBarTitle, this.companyId});

  @override
  ConsumerState<CompanyListWidget> createState() => _CompanyListWidgetState();
}

class _CompanyListWidgetState extends ConsumerState<CompanyListWidget> {
  late final ValueNotifier<String?> _selectedCompanyId;

  @override
  void initState() {
    _selectedCompanyId = ValueNotifier<String?>(widget.companyId);

    super.initState();
  }

  @override
  void dispose() {
    _selectedCompanyId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          return;
        }
        if (context.mounted) {
          Navigator.pop(context, _selectedCompanyId.value);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(widget.appBarTitle)),
        body: Card(
          margin: EdgeInsets.all(16),
          child: ref
              .watch(companiesGetAllProvider)
              .when(
                loading: () => Center(child: CircularProgressIndicator()),
                error: (err, stack) => Container(),
                data: (list) {
                  if (list.isEmpty) {
                    return Container();
                  } else {
                    return ValueListenableBuilder<String?>(
                      valueListenable: _selectedCompanyId,
                      builder: (BuildContext context, String? selectedCompany, Widget? _) {
                        return ListView.builder(
                          itemCount: list.length,
                          padding: EdgeInsets.all(16),
                          itemBuilder: (context, index) {
                            final item = list[index];

                            bool selected = item.id == selectedCompany;

                            return Card(
                              clipBehavior: Clip.antiAlias,
                              color: (selected) ? Colors.green.shade100 : null,
                              child: InkWell(
                                onTap: () {
                                  if (_selectedCompanyId.value == item.id) {
                                    _selectedCompanyId.value = null;
                                  } else {
                                    _selectedCompanyId.value = item.id;
                                  }
                                },
                                child: SlidableEditDeleteActions(
                                  slidableIndex: index,
                                  onPressedEditAction: (_) => context.push('/company/add', extra: item),
                                  onPressedDeleteAction: (_) {
                                    if (item.id != null) {
                                      ref.read(companyNotifierProvider.notifier).deleteCompany(item.id!);
                                    }
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.all(16),
                                    child: Text(item.name),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  }
                },
              ),
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: FloatingActionButton(onPressed: () => context.push('/company/add'), child: Icon(Icons.add_rounded)),
        ),
      ),
    );
  }
}
