import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../features/firebase/data/provider/firebase_providers.dart';
import '../../domain/company_repository.dart';
import '../company_repository_impl.dart';

part 'company_data_provider.g.dart';

@riverpod
CompanyRepository companyRepository(Ref ref) {
  return CompanyRepositoryImpl(ref.watch(firestoreProvider));
}
