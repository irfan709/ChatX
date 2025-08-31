import 'package:chatx/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthUseCase {
  final AuthRepository repository;

  AuthUseCase({required this.repository});

  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(FirebaseAuthException) verificationFailed,
    required void Function(String) codeSent,
  }) {
    return repository.sendOtp(
      phoneNumber: phoneNumber,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
    );
  }

  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required void Function(FirebaseAuthException exception) onError,
  }) {
    return repository.verifyOtp(
      verificationId: verificationId,
      smsCode: smsCode,
      onError: onError,
    );
  }
}
