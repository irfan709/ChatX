import 'package:chatx/features/auth/data/datasource/auth_datasource.dart';
import 'package:chatx/features/auth/domain/entity/user_entity.dart';
import 'package:chatx/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDatasource datasource;

  AuthRepositoryImpl({required this.datasource});

  @override
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(FirebaseAuthException p1) verificationFailed,
    required void Function(String p1) codeSent,
  }) {
    return datasource.sendOtp(
      phoneNumber: phoneNumber,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
    );
  }

  @override
  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required void Function(FirebaseAuthException exception) onError,
  }) {
    return datasource.verifyOtp(
      verificationId: verificationId,
      smsCode: smsCode,
      onError: onError,
    );
  }

  @override
  Future<void> saveUser(String name, String bio, String fcm) {
    return datasource.saveUser(name, bio, fcm);
  }

  @override
  Future<UserEntity?> getCurrentUser() {
    return datasource.getCurrentUser();
  }

  @override
  Future<UserEntity?> getReceiverUser(String receiverId) {
    return datasource.getReceiverUser(receiverId);
  }
}
