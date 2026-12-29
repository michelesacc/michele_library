import 'package:collection/collection.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../user/domain/entities/user_entity.dart';
import '../domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  late final FirebaseAuth _auth;

  AuthRepositoryImpl(this._auth);

  @override
  String? getCurrentUserUid() => _auth.currentUser?.uid;

  @override
  bool isLoggedOut() => _auth.currentUser == null;

  @override
  Stream<UserEntity?> authStateChanges() {
    return _auth.authStateChanges().map(
      (user) => user == null
          ? null
          : UserEntity(
              uid: user.uid,
              email: user.email,
              phoneNumber: user.phoneNumber,
            ),
    );
  }

  @override
  Future<void> signOut() async {
    UserInfo? gUserInfo = _auth.currentUser?.providerData.firstWhereOrNull((userInfo) {
      return userInfo.providerId.trim().toLowerCase().contains("google");
    });
    if (gUserInfo != null) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (e) {
        // ignore: avoid_print
      }
    }
    await _auth.signOut();
  }
}
