import 'package:chatx/features/auth/domain/repository/auth_repository.dart';

class SaveUserUseCase {
  final AuthRepository repository;

  SaveUserUseCase({required this.repository});

  Future<void> saveUser(String name, String bio, String fcm) {
    return repository.saveUser(name, bio, fcm);
  }
}
