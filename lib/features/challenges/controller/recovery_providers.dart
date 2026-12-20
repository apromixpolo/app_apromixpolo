import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../control/recovery_dao.dart';
import '../service/recovery_service.dart';
import 'settlement_providers.dart';

final recoveryServiceProvider = Provider(
  (ref) => RecoveryService(RecoveryDao(ref.watch(databaseProvider))),
);

/// The pending streak-recovery challenge, or null when there is none.
final recoveryChallengeProvider = StreamProvider((ref) async* {
  await ref.watch(daySettlementProvider.future);
  yield* ref.watch(recoveryServiceProvider).watchPending();
});
