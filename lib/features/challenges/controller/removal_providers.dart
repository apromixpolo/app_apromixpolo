import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../control/removal_dao.dart';
import '../service/removal_service.dart';

final removalServiceProvider = Provider(
  (ref) => RemovalService(RemovalDao(ref.watch(databaseProvider))),
);

/// The challenge to remove an app, by app id. Null if the app is not in
/// the blacklist.
final removalChallengeProvider = FutureProvider.autoDispose.family(
  (ref, int appId) => ref.watch(removalServiceProvider).start(appId),
);
