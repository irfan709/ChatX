import 'package:chatx/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VerifyOtpUseCase {
  final AuthRepository repository;

  VerifyOtpUseCase({required this.repository});

  Future<void> execute({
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
