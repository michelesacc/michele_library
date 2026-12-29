import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_net_core/presentation/provider/net_core_auth_provider.dart';
import '../../domain/net_core_calls_repository.dart';
import '../net_core_calls_repository_impl.dart';

part 'net_core_calls_data_provider.g.dart';

@riverpod
NetCoreCallsRepository netCoreCallsRepository(Ref ref) {
  final dio = ref.watch(netCoreDioProvider);
  return NetCoreCallsRepositoryImpl(dio: dio);
}
