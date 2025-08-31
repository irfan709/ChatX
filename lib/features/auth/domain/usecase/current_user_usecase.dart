import 'package:chatx/features/auth/domain/repository/auth_repository.dart';

import '../entity/user_entity.dart';

class CurrentUserUseCase {
  final AuthRepository repository;

  CurrentUserUseCase({required this.repository});

  Future<UserEntity?> getCurrentUser() {
    return repository.getCurrentUser();
  }
}
