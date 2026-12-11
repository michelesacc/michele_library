import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../features/firebase/data/provider/firebase_providers.dart';
import '../../data/company_repository_impl.dart';
import '../../domain/company_repository.dart';
import '../../domain/entities/company_entity.dart';
import '../../domain/usecases/company_use_cases.dart';

part 'company_provider.g.dart';

@riverpod
CompanyRepository company(Ref ref) {
  return CompanyRepositoryImpl(ref.watch(firestoreProvider));
}

@riverpod
SaveCompanyUseCase saveCompanyUseCase(Ref ref) {
  return SaveCompanyUseCase(ref.watch(companyProvider));
}

@riverpod
DeleteCompanyUseCase deleteCompanyUseCase(Ref ref) {
  return DeleteCompanyUseCase(ref.watch(companyProvider));
}

@riverpod
GetCompaniesUseCase getCompaniesUseCase(Ref ref) {
  return GetCompaniesUseCase(ref.watch(companyProvider));
}

@riverpod
Stream<List<CompanyEntity>> companiesGetAll(Ref ref) {
  return ref.watch(getCompaniesUseCaseProvider)();
}

@Riverpod(keepAlive: true, name: 'companyNotifierProvider')
class CompanyNotifier extends _$CompanyNotifier {
  @override
  FutureOr<void> build() {
    // no-op
  }

  Future<void> saveCompany(CompanyEntity value) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(saveCompanyUseCaseProvider)(value));
  }

  Future<void> deleteCompany(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(deleteCompanyUseCaseProvider)(id));
  }
}
