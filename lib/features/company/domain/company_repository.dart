import 'entities/company_entity.dart';

abstract class CompanyRepository {
  Future<void> createCompany(String name);

  Stream<List<CompanyEntity>> readAllCompanies();

  Future<void> createUpdateCompany(CompanyEntity value);

  Future<bool> deleteCompany(String id);
}
