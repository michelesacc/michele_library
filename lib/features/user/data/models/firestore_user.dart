import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';

class FirestoreUser {
  final String? email;
  final String? phoneNumber;
  final String? uid;
  final String? packageName;
  final String? buildNumber;
  final String? company;

  FirestoreUser({this.email, this.phoneNumber, this.uid, this.packageName, this.buildNumber, this.company});

  factory FirestoreUser.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot, SnapshotOptions? options) {
    final data = snapshot.data();
    return FirestoreUser(
      email: data?['email'],
      phoneNumber: data?['phoneNumber'],
      uid: data?['uid'],
      packageName: data?['packageName'],
      buildNumber: data?['buildNumber'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      if (email != null) "email": email,
      if (phoneNumber != null) "phoneNumber": phoneNumber,
      if (uid != null) "uid": uid,
      if (packageName != null) "packageName": packageName,
      if (buildNumber != null) "buildNumber": buildNumber,
    };
  }

  FirestoreUser copyWith({
    String? email,
    String? phoneNumber,
    String? uid,
    String? packageName,
    String? buildNumber,
    String? company,
  }) {
    return FirestoreUser(
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      uid: uid ?? this.uid,
      packageName: packageName ?? this.packageName,
      buildNumber: buildNumber ?? this.buildNumber,
      company: company ?? this.company,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      email: email,
      phoneNumber: phoneNumber,
      uid: uid,
      packageName: packageName,
      buildNumber: buildNumber,
      company: company,
    );
  }

  factory FirestoreUser.fromEntity(UserEntity entity) {
    return FirestoreUser(
      email: entity.email,
      phoneNumber: entity.phoneNumber,
      uid: entity.uid,
      packageName: entity.packageName,
      buildNumber: entity.buildNumber,
      company: entity.company,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FirestoreUser &&
          runtimeType == other.runtimeType &&
          email == other.email &&
          phoneNumber == other.phoneNumber &&
          uid == other.uid &&
          packageName == other.packageName &&
          buildNumber == other.buildNumber &&
          company == other.company;

  @override
  int get hashCode => Object.hash(email, phoneNumber, uid, packageName, buildNumber, company);
}

class EnabledFirestoreUser {
  final int? access;
  final String? company;
  final String uid;

  EnabledFirestoreUser({this.access, this.company, required this.uid});

  factory EnabledFirestoreUser.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    return EnabledFirestoreUser(access: data?['access'], company: data?['company'], uid: data?['uid'] ?? snapshot.id);
  }

  Map<String, dynamic> toFirestore() {
    return {if (access != null) "access": access?.toInt(), if (company != null) "company": company, "uid": uid};
  }

  EnabledFirestoreUser copyWith({int? access, String? company, String? uid}) {
    return EnabledFirestoreUser(access: access ?? this.access, company: company ?? this.company, uid: uid ?? this.uid);
  }

  EnabledUserEntity toEntity() {
    return EnabledUserEntity(access: access, company: company, uid: uid);
  }

  factory EnabledFirestoreUser.fromEntity(EnabledUserEntity entity) {
    return EnabledFirestoreUser(access: entity.access, company: entity.company, uid: entity.uid);
  }

  bool isSuperAdmin() => (access ?? -1) == 99;

  bool isAdmin() => (access ?? -1) == 33;

  bool isEnabled() => access != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EnabledFirestoreUser &&
          runtimeType == other.runtimeType &&
          uid == other.uid &&
          access == other.access &&
          company == other.company;

  @override
  int get hashCode => Object.hash(uid, access, company);
}
