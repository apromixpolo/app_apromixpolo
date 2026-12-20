import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../../routines/controller/routine_providers.dart';
import '../control/recovery_dao.dart';
import '../control/settlement_dao.dart';
import '../service/settlement_service.dart';

final settlementServiceProvider = Provider((ref) {
  final db = ref.watch(databaseProvider);
  return SettlementService(SettlementDao(db), RecoveryDao(db));
});

/// Settles the finished days. It waits for today's logs to be prepared,
/// which also closes the pending logs of past days.
final daySettlementProvider = FutureProvider<void>((ref) async {
  await ref.watch(todayRoutinesProvider.future);
  await ref.watch(settlementServiceProvider).settle(DateTime.now());
});
