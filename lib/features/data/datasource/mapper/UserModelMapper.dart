
import 'package:my_travaly/features/data/model/user_model.dart';
import 'package:my_travaly/features/domain/entity/UserEntity.dart';

class UserModelMapper {
  /// Converts a [UserModel] (Data Layer) instance to a [UserEntity] (Domain Layer) instance.
  static UserEntity fromModel(UserModel model) {
    return UserEntity(
      id: model.id,
      name: model.displayName ?? model.email ?? 'Unknown User',
      email: model.email ?? '',
      photoUrl: model.photoUrl ?? '',
    );
  }
}