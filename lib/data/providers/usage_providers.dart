import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/routine_rules.dart';
import '../repositories/usage_repository.dart';
import '../services/usage_service.dart';
import 'database_provider.dart';

const _usageService = UsageService();

final usageServiceProvider = Provider((ref) => _usageService);

final usageRepositoryProvider = Provider(
  (ref) => UsageRepository(ref.watch(databaseProvider)),
);

/// Whether the usage access permission is granted. Invalidate it when the
/// app resumes, because the user grants it in Android settings.
final usageAccessProvider = FutureProvider<bool>(
  (ref) => ref.watch(usageServiceProvider).hasAccess(),
);

/// Copies the last 7 days of usage from Android into the database.
/// Android only keeps a few days of detail.
final usageSyncProvider = FutureProvider<void>((ref) async {
  final service = ref.watch(usageServiceProvider);
  if (!await ref.watch(usageAccessProvider.future)) return;
  final repository = ref.watch(usageRepositoryProvider);
  final now = DateTime.now();
  for (var i = 0; i < 7; i++) {
    final day = DateTime(now.year, now.month, now.day - i);
    await repository.saveDay(day, await service.usageForDay(day, now));
  }
});

/// Usage from the day before [mondayKey] up to its Sunday.
final usageDataProvider =
    StreamProvider.family<UsageData, String>((ref, mondayKey) async* {
  await ref.watch(usageSyncProvider.future);
  final monday = DateTime.parse(mondayKey);
  yield* ref.watch(usageRepositoryProvider).watch(
        DateTime(monday.year, monday.month, monday.day - 1),
        DateTime(monday.year, monday.month, monday.day + 6),
      );
});

String mondayKeyOf(DateTime date) =>
    dateKey(DateTime(date.year, date.month, date.day - (date.weekday - 1)));

final installedAppsProvider = FutureProvider<List<InstalledApp>>(
  (ref) => ref.watch(usageServiceProvider).installedApps(),
);
