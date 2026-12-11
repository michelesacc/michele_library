import '../company_repository.dart';
import '../entities/company_entity.dart';

class SaveCompanyUseCase {
  final CompanyRepository _repository;
  SaveCompanyUseCase(this._repository);

  Future<void> call(CompanyEntity company) => _repository.createUpdateCompany(company);
}

class DeleteCompanyUseCase {
  final CompanyRepository _repository;
  DeleteCompanyUseCase(this._repository);

  Future<bool> call(String id) => _repository.deleteCompany(id);
}

class GetCompaniesUseCase {
  final CompanyRepository _repository;
  GetCompaniesUseCase(this._repository);

  Stream<List<CompanyEntity>> call() => _repository.readAllCompanies();
}
