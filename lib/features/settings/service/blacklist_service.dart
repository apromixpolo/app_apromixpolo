import '../../../data/database/app_database.dart';
import '../control/blacklist_dao.dart';

/// The blacklist managed from Settings. Adding apps is free; removing one
/// needs a recovery challenge, which is not built yet, so it is not offered.
class BlacklistService {
  BlacklistService(this._dao);

  final BlacklistDao _dao;

  Stream<List<AppData>> watchAll() => _dao.watchAll();

  Future<void> add(List<BlacklistCandidate> apps) =>
      apps.isEmpty ? Future.value() : _dao.add(apps);
}
