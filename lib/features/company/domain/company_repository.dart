abstract class CompanyRepository<T> {
  Future createCompany(String name);

  Stream<List<T>> readAllCompanies();

  Future createUpdateCompany(T value);

  Future<bool> deleteCompany(String id);
}
