import 'package:cloud_firestore/cloud_firestore.dart';

class Company {
  final String? id;
  final String name;

  Company({this.id, required this.name});

  factory Company.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot, SnapshotOptions? options) {
    final data = snapshot.data();
    return Company(id: snapshot.id, name: data?['name']);
  }

  Map<String, dynamic> toFirestore() {
    return {"name": name};
  }

  Company copyWith({String? id, String? name}) {
    return Company(id: id ?? this.id, name: name ?? this.name);
  }
}
