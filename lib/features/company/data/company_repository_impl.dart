import 'package:cloud_firestore/cloud_firestore.dart';
import '../../firebase/data/firestore_mixin.dart';
import '../domain/company_repository.dart';
import '../domain/entities/company_entity.dart';
import 'models/company.dart';

class CompanyRepositoryImpl with FirestoreHelp implements CompanyRepository {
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
  Stream<List<CompanyEntity>> readAllCompanies() {
    return watchAll(
      _firestore,
      _companiesCollectionName,
      Company.fromFirestore,
      (Company elem, options) => elem.toFirestore(),
      orderBy: "name",
    ).map((list) => list.map((dto) => dto.toEntity()).toList());
  }

  @override
  Future<void> createUpdateCompany(CompanyEntity value) async {
    final dto = Company.fromEntity(value);
    if (dto.id?.trim().isNotEmpty ?? false) {
      await update(
        _firestore,
        _companiesCollectionName,
        Company.fromFirestore,
        (Company elem, options) => elem.toFirestore(),
        dto.id!,
        dto,
      );
    } else if (dto.name.trim().isNotEmpty) {
      await createCompany(dto.name);
    }
  }

  @override
  Future<bool> deleteCompany(String id) async {
    return await delete(_firestore, _companiesCollectionName, id);
  }
}
