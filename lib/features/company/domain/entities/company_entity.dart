class CompanyEntity {
  final String? id;
  final String name;

  const CompanyEntity({this.id, required this.name});

  CompanyEntity copyWith({String? id, String? name}) {
    return CompanyEntity(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompanyEntity && runtimeType == other.runtimeType && id == other.id && name == other.name;

  @override
  int get hashCode => Object.hash(id, name);
}
