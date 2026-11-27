import 'package:cloud_firestore/cloud_firestore.dart';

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
      buildNumber: packageName ?? this.buildNumber,
      company: company ?? this.company,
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

  bool isSuperAdmin() {
    return (access ?? -1) == 99;
  }

  bool isAdmin() {
    return (access ?? -1) == 33;
  }

  bool isEnabled() {
    return access != null;
  }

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
