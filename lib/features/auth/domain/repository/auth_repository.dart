import 'package:firebase_auth/firebase_auth.dart';

import '../entity/user_entity.dart';

abstract class AuthRepository {
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(FirebaseAuthException) verificationFailed,
    required void Function(String) codeSent,
  });

  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required void Function(FirebaseAuthException exception) onError,
  });

  Future<void> saveUser(String name, String bio, String fcm);

  Future<UserEntity?> getCurrentUser();

  Future<UserEntity?> getReceiverUser(String receiverId);
}
