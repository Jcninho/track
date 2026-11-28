
import '../entities/user_profile_entity.dart';

abstract class UserProfileRepository {
  Stream<UserProfileEntity> watchProfile();
  Future<void> saveProfile(UserProfileEntity profile);
}
