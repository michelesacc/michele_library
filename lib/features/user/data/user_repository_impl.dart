import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../firebase/data/firestore_mixin.dart';
import 'models/firestore_user.dart';
import '../domain/user_repository.dart';
import 'package:package_info_plus/package_info_plus.dart';

class UserRepositoryImpl with FirestoreHelp implements UserRepository<User, FirestoreUser> {
  final String _usersCollectionName = "users";
  final String _enabledUsersCollectionName = "enabled_users";

  late final FirebaseFirestore _firestore;

  UserRepositoryImpl(this._firestore);

  @override
  Future<void> createUser(User user) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    FirestoreUser firebaseUser = FirestoreUser(
      email: user.email,
      phoneNumber: user.phoneNumber,
      uid: user.uid,
      packageName: packageInfo.packageName,
      buildNumber: packageInfo.buildNumber,
    );
    await create(
      _firestore,
      _usersCollectionName,
      FirestoreUser.fromFirestore,
      (FirestoreUser elem, options) => elem.toFirestore(),
      firebaseUser,
      path: user.uid,
    );
  }

  @override
  Stream<List<FirestoreUser>> readAllUsers() {
    return watchAll(
      _firestore,
      _usersCollectionName,
      FirestoreUser.fromFirestore,
      (FirestoreUser elem, options) => elem.toFirestore(),
    );
  }

  @override
  Stream<EnabledFirestoreUser?> userAccessChanges(String uid) {
    return read(
      _firestore,
      _enabledUsersCollectionName,
      EnabledFirestoreUser.fromFirestore,
      (EnabledFirestoreUser elem, options) => elem.toFirestore(),
      uid,
    );
  }

  @override
  Future<void> updateAccessUser(FirestoreUser value, {bool enable = false, bool admin = false}) async {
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
