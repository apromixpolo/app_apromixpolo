import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_providers.dart';
import '../../../data/providers/database_provider.dart';
import '../control/usage_dao.dart';
import '../control/usage_source.dart';
import '../entity/usage_data.dart';
import '../service/usage_stats_service.dart';

final usageDaoProvider = Provider(
  (ref) => UsageDao(ref.watch(databaseProvider)),
);

final usageSourceProvider = Provider(
  (ref) => UsageSource(ref.watch(usageServiceProvider)),
);

final usageStatsServiceProvider = Provider(
  (ref) => UsageStatsService(
    dao: ref.watch(usageDaoProvider),
    source: ref.watch(usageSourceProvider),
  ),
);

/// Whether the usage access permission is granted. Invalidate it when the
/// app resumes, because the user grants it in Android settings.
final usageAccessProvider = FutureProvider<bool>(
  (ref) => ref.watch(usageStatsServiceProvider).hasAccess(),
);

/// Copies the last 7 days of usage from Android into the database.
final usageSyncProvider = FutureProvider<void>((ref) async {
  if (!await ref.watch(usageAccessProvider.future)) return;
  await ref.watch(usageStatsServiceProvider).syncRecentDays(DateTime.now());
});

/// Usage from the day before [mondayKey] up to its Sunday.
final usageDataProvider =
    StreamProvider.family<UsageData, String>((ref, mondayKey) async* {
  await ref.watch(usageSyncProvider.future);
  final monday = DateTime.parse(mondayKey);
  yield* ref.watch(usageStatsServiceProvider).watch(
        DateTime(monday.year, monday.month, monday.day - 1),
        DateTime(monday.year, monday.month, monday.day + 6),
      );
});
