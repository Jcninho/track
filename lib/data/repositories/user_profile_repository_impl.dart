import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../datasources/local/daos/user_profile_dao.dart';
import '../mappers/user_profile_mapper.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final UserProfileDao dao;

  const UserProfileRepositoryImpl(this.dao);

  @override
  Stream<UserProfileEntity> watchProfile() {
    return dao.watchProfileRow().map(
          (row) => row?.toEntity() ?? const UserProfileEntity(),
    );
  }

  @override
  Future<void> saveProfile(UserProfileEntity profile) {
    return dao.upsertProfile(profile.toCompanion(id: 1));
  }
}
