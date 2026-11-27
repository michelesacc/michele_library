import 'package:cloud_firestore/cloud_firestore.dart';
import '../../firebase/data/firestore_mixin.dart';
import 'models/company.dart';
import '../domain/company_repository.dart';

class CompanyRepositoryImpl with FirestoreHelp implements CompanyRepository<Company> {
  final String _companiesCollectionName = "companies";

  late final FirebaseFirestore _firestore;

  CompanyRepositoryImpl(this._firestore);

  @override
  Future<void> createCompany(String name) async {
    Company company = Company(name: name);
    await create(
      _firestore,
      _companiesCollectionName,
      Company.fromFirestore,
      (Company elem, options) => elem.toFirestore(),
      company,
    );
  }

  @override
  Stream<List<Company>> readAllCompanies() {
    return watchAll(
      _firestore,
      _companiesCollectionName,
      Company.fromFirestore,
      (Company elem, options) => elem.toFirestore(),
      orderBy: "name",
    );
  }

  @override
  Future<void> createUpdateCompany(Company value) async {
    if (value.id?.trim().isNotEmpty ?? false) {
      await update(
        _firestore,
        _companiesCollectionName,
        Company.fromFirestore,
        (Company elem, options) => elem.toFirestore(),
        value.id!,
        value,
      );
    } else if (value.name.trim().isNotEmpty) {
      await createCompany(value.name);
    }
  }

  @override
  Future<bool> deleteCompany(String id) async {
    return await delete(_firestore, _companiesCollectionName, id);
  }
}
