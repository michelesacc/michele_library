import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../features/firebase/data/provider/firebase_providers.dart';
import '../../domain/auth_repository.dart';
import '../auth_repository_impl.dart';

part 'auth_data_provider.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(ref.watch(firebaseAuthProvider));
}
