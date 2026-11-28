
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'user_profile_dao.g.dart';

@DriftAccessor(tables: [UserProfilesTable])
class UserProfileDao extends DatabaseAccessor<AppDatabase>
    with _$UserProfileDaoMixin {
  UserProfileDao(super.db);

  Stream<UserProfilesTableData?> watchProfileRow() {
    final query = select(userProfilesTable)..where((t) => t.id.equals(1));
    return query.watchSingleOrNull();
  }

  Future<void> upsertProfile(UserProfilesTableCompanion companion) async {
    await into(userProfilesTable).insertOnConflictUpdate(companion);
  }
}
