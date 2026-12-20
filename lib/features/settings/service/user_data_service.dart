import '../control/user_data_dao.dart';

/// Deleting the data that the app keeps on the phone.
class UserDataService {
  UserDataService(this._dao);

  final UserDataDao _dao;

  Future<void> deleteAll() => _dao.deleteAll();
}
