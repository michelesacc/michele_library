import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../features/firebase/data/provider/firebase_providers.dart';
import '../../domain/user_repository.dart';
import '../user_repository_impl.dart';

part 'user_data_provider.g.dart';

@riverpod
UserRepository userRepository(Ref ref) {
  return UserRepositoryImpl(ref.watch(firestoreProvider));
}
