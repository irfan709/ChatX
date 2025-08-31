import 'package:chatx/features/auth/domain/repository/auth_repository.dart';

import '../entity/user_entity.dart';

class ReceiverUserUseCase {
  final AuthRepository repository;

  ReceiverUserUseCase({required this.repository});

  Future<UserEntity?> getReceiverUser(String receiverId) {
    return repository.getReceiverUser(receiverId);
  }
}
