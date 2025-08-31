import 'package:chatx/features/auth/data/model/user_model.dart';
import 'package:chatx/features/auth/domain/entity/user_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthDatasource {
  final FirebaseAuth auth;

  AuthDatasource({required this.auth});

  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(FirebaseAuthException exception) verificationFailed,
    required void Function(String verificationId) codeSent,
  }) async {
    try {
      await auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: Duration(seconds: 60),
        verificationCompleted: (PhoneAuthCredential credential) async {
          await auth.signInWithCredential(credential);
        },
        verificationFailed: verificationFailed,
        codeSent: (verificationId, forceResendingToken) {
          codeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (verificationId) {},
      );
    } on FirebaseAuthException catch (e) {
      verificationFailed(e);
    } catch (e) {
      verificationFailed(
        FirebaseAuthException(code: 'unknown', message: e.toString()),
      );
    }
  }

  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required void Function(FirebaseAuthException exception) onError,
  }) async {
    try {
      final PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      await auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      onError(e);
    } catch (e) {
      onError(FirebaseAuthException(code: 'unknown', message: e.toString()));
    }
  }

  Future<void> saveUser(String name, String bio, fcm) async {
    final firebaseUser = auth.currentUser;

    if (firebaseUser == null) {
      throw Exception("No user is currently signed in.");
    }

    try {
      final reference = FirebaseFirestore.instance.collection("users");

      final user = UserModel(
        id: firebaseUser.uid,
        name: name,
        phoneNumber: firebaseUser.phoneNumber!,
        bio: bio,
        fcm: fcm ?? ''
      );

      await reference
          .doc(firebaseUser.uid)
          .set(user.toMap(), SetOptions(merge: true));
    } catch (e) {
      throw Exception("Failed to save user: $e");
    }
  }

  Future<UserEntity?> getCurrentUser() async {
    final firebaseUser = auth.currentUser;

    if (firebaseUser == null) {
      return null;
    }

    final docSnapshot = await FirebaseFirestore.instance
        .collection("users")
        .doc(firebaseUser.uid)
        .get();

    final data = docSnapshot.data();

    if (data == null) {
      return null;
    }

    return UserModel.fromMap(data);
  }

  Future<UserEntity?> getReceiverUser(String receiverId) async {
    try {
      final docSnapshot = await FirebaseFirestore.instance
          .collection("users")
          .doc(receiverId)
          .get();

      final data = docSnapshot.data();

      if (data == null) {
        return null;
      }

      return UserModel.fromMap(data);
    } catch (e) {
      throw Exception("Failed to fetch receiver user: ${e.toString()}");
    }
  }
}
