import '../../../data/database/app_database.dart';
import '../entity/routine_draft.dart';
import '../entity/routine_edit_data.dart';
import '../service/routine_service.dart';

/// What the routine form and list can do. The pages call these instead of
/// the service.
class RoutineEditActions {
  RoutineEditActions(this._service);

  final RoutineService _service;

  Future<RoutineEditData> load(int id) => _service.loadForEdit(id);

  Future<List<AppData>> blacklistedApps() => _service.blacklistedApps();

  Future<int> save(RoutineDraft draft) => _service.save(draft, DateTime.now());

  Future<void> delete(int id) => _service.deactivate(id, DateTime.now());
}
