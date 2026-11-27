abstract class UserRepository<T, V> {
  Future<void> createUser(T user);

  Stream readAllUsers();

  Stream userAccessChanges(String uid);

  Future<void> updateAccessUser(V value, {bool enable = false, bool admin = false});
}
