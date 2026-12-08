import 'package:cloud_firestore/cloud_firestore.dart';

mixin FirestoreHelp {
  /// bool `merge = true` : changes the behavior of a set() call to only replace the values
  /// specified in its data argument. Fields omitted from the set() call remain untouched.
  Future<void> create<T>(
    FirebaseFirestore instance,
    String collectionPath,
    FromFirestore<T> fromFirestore,
    ToFirestore<T> toFirestore,
    T element, {
    String? path,
    bool merge = true,
  }) async {
    await instance
        .collection(collectionPath)
        .withConverter(fromFirestore: fromFirestore, toFirestore: toFirestore)
        .doc(path)
        .set(element, SetOptions(merge: merge));
  }

  Stream<T?> read<T>(
    FirebaseFirestore instance,
    String collectionPath,
    FromFirestore<T> fromFirestore,
    ToFirestore<T> toFirestore,
    String path,
  ) {
    return instance
        .collection(collectionPath)
        .withConverter(fromFirestore: fromFirestore, toFirestore: toFirestore)
        .doc(path)
        .snapshots()
        .map((snapshot) => snapshot.data());
  }

  Future<T?> readOne<T>(
    FirebaseFirestore instance,
    String collectionPath,
    FromFirestore<T> fromFirestore,
    ToFirestore<T> toFirestore,
    String path,
    Source? source,
  ) async {
    return (await instance
            .collection(collectionPath)
            .withConverter(fromFirestore: fromFirestore, toFirestore: toFirestore)
            .doc(path)
            .get((source != null) ? GetOptions(source: Source.server) : null))
        .data();
  }

  Stream<List<T>> watchAll<T>(
    FirebaseFirestore instance,
    String collectionPath,
    FromFirestore<T> fromFirestore,
    ToFirestore<T> toFirestore, {
    String? orderBy,
  }) {
    if (orderBy?.trim().isNotEmpty ?? false) {
      return instance
          .collection(collectionPath)
          .orderBy(orderBy!)
          .withConverter(fromFirestore: fromFirestore, toFirestore: toFirestore)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    } else {
      return instance
          .collection(collectionPath)
          .withConverter(fromFirestore: fromFirestore, toFirestore: toFirestore)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    }
  }

  Future<void> update<T>(
    FirebaseFirestore instance,
    String collectionPath,
    FromFirestore<T> fromFirestore,
    ToFirestore<T> toFirestore,
    String path,
    T element,
  ) async {
    await create(instance, collectionPath, fromFirestore, toFirestore, element, path: path, merge: false);
  }

  Future<bool> delete<T>(FirebaseFirestore instance, String collectionPath, String path) async {
    bool result = false;
    await instance
        .collection(collectionPath)
        .doc(path)
        .delete()
        .then((doc) => result = true, onError: (e) => result = false);
    return result;
  }
}
