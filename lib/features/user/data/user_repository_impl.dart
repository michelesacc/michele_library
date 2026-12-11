import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../firebase/data/firestore_mixin.dart';
import '../domain/entities/user_entity.dart';
import '../domain/user_repository.dart';
import 'models/firestore_user.dart';

class UserRepositoryImpl with FirestoreHelp implements UserRepository {
  final String _usersCollectionName = "users";
  final String _enabledUsersCollectionName = "enabled_users";

  late final FirebaseFirestore _firestore;

  UserRepositoryImpl(this._firestore);

  @override
  Future<void> createUser({
    required String uid,
    String? email,
    String? phoneNumber,
  }) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    FirestoreUser firebaseUser = FirestoreUser(
      email: email,
      phoneNumber: phoneNumber,
      uid: uid,
      packageName: packageInfo.packageName,
      buildNumber: packageInfo.buildNumber,
    );
    await create(
      _firestore,
      _usersCollectionName,
      FirestoreUser.fromFirestore,
      (FirestoreUser elem, options) => elem.toFirestore(),
      firebaseUser,
      path: uid,
    );
  }

  @override
  Stream<List<UserEntity>> readAllUsers() {
    return watchAll(
      _firestore,
      _usersCollectionName,
      FirestoreUser.fromFirestore,
      (FirestoreUser elem, options) => elem.toFirestore(),
    ).map((list) => list.map((dto) => dto.toEntity()).toList());
  }

  @override
  Stream<EnabledUserEntity?> userAccessChanges(String uid) {
    return read(
      _firestore,
      _enabledUsersCollectionName,
      EnabledFirestoreUser.fromFirestore,
      (EnabledFirestoreUser elem, options) => elem.toFirestore(),
      uid,
    ).map((dto) => dto?.toEntity());
  }

  @override
  Future<void> updateAccessUser(UserEntity value, {bool enable = false, bool admin = false}) async {
    if (value.uid?.trim().isNotEmpty ?? false) {
      EnabledFirestoreUser firebaseUser = EnabledFirestoreUser(
        access: admin
            ? 33
            : enable
            ? 0
            : null,
        uid: value.uid!,
        company: value.company,
      );

      await update(
        _firestore,
        _enabledUsersCollectionName,
        EnabledFirestoreUser.fromFirestore,
        (EnabledFirestoreUser elem, options) => elem.toFirestore(),
        value.uid!,
        firebaseUser,
      );
    }
  }
}
