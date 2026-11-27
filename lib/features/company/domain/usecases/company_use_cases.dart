import '../../data/models/company.dart';
import '../company_repository.dart';

class SaveCompanyUseCase {
  final CompanyRepository<Company> _repository;
  SaveCompanyUseCase(this._repository);

  Future<void> call(Company company) => _repository.createUpdateCompany(company);
}

class DeleteCompanyUseCase {
  final CompanyRepository<Company> _repository;
  DeleteCompanyUseCase(this._repository);

  Future<bool> call(String id) => _repository.deleteCompany(id);
}

class GetCompaniesUseCase {
  final CompanyRepository<Company> _repository;
  GetCompaniesUseCase(this._repository);

  Stream<List<Company>> call() => _repository.readAllCompanies();
}
