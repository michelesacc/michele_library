class UserEntity {
  final String? email;
  final String? phoneNumber;
  final String? uid;
  final String? packageName;
  final String? buildNumber;
  final String? company;

  const UserEntity({
    this.email,
    this.phoneNumber,
    this.uid,
    this.packageName,
    this.buildNumber,
    this.company,
  });

  UserEntity copyWith({
    String? email,
    String? phoneNumber,
    String? uid,
    String? packageName,
    String? buildNumber,
    String? company,
  }) {
    return UserEntity(
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      uid: uid ?? this.uid,
      packageName: packageName ?? this.packageName,
      buildNumber: buildNumber ?? this.buildNumber,
      company: company ?? this.company,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntity &&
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

class EnabledUserEntity {
  final int? access;
  final String? company;
  final String uid;

  const EnabledUserEntity({this.access, this.company, required this.uid});

  EnabledUserEntity copyWith({int? access, String? company, String? uid}) {
    return EnabledUserEntity(
      access: access ?? this.access,
      company: company ?? this.company,
      uid: uid ?? this.uid,
    );
  }

  bool isSuperAdmin() => (access ?? -1) == 99;

  bool isAdmin() => (access ?? -1) == 33;

  bool isEnabled() => access != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EnabledUserEntity &&
          runtimeType == other.runtimeType &&
          uid == other.uid &&
          access == other.access &&
          company == other.company;

  @override
  int get hashCode => Object.hash(uid, access, company);
}
