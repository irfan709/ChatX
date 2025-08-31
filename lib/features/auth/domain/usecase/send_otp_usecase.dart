import 'package:chatx/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SendOtpUseCase {
  final AuthRepository repository;

  SendOtpUseCase({required this.repository});

  Future<void> execute({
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
}
