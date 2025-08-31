import 'package:chatx/features/auth/data/datasource/auth_datasource.dart';
import 'package:chatx/features/auth/data/repository/auth_repository_impl.dart';
import 'package:chatx/features/auth/domain/entity/user_entity.dart';
import 'package:chatx/features/auth/domain/usecase/current_user_usecase.dart';
import 'package:chatx/features/auth/domain/usecase/receiver_user_usecase.dart';
import 'package:chatx/features/auth/domain/usecase/save_user_usecase.dart';
import 'package:chatx/features/auth/domain/usecase/send_otp_usecase.dart';
import 'package:chatx/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:chatx/features/auth/presentation/riverpod/state/auth_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/repository/auth_repository.dart';

class AuthProvider extends StateNotifier<AuthState> {
  final SendOtpUseCase sendOtpUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final SaveUserUseCase saveUserUseCase;

  AuthProvider({
    required this.sendOtpUseCase,
    required this.verifyOtpUseCase,
    required this.saveUserUseCase,
  }) : super(AuthState.initial());

  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(FirebaseAuthException) verificationFailed,
    required void Function(String) codeSent,
  }) async {
    try {
      state = state.copyWith(isLoading: true, isSuccess: false, error: '');
      await sendOtpUseCase.execute(
        phoneNumber: phoneNumber,
        verificationFailed: verificationFailed,
        codeSent: codeSent,
      );
      state = state.copyWith(isLoading: false, isSuccess: true, error: '');
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required void Function(FirebaseAuthException exception) onError,
  }) async {
    try {
      state = state.copyWith(isLoading: true, isSuccess: false, error: '');
      await verifyOtpUseCase.execute(
        verificationId: verificationId,
        smsCode: smsCode,
        onError: onError,
      );
      state = state.copyWith(isLoading: false, isSuccess: true, error: '');
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> saveUser(String name, String bio, String fcm) async {
    try {
      state = state.copyWith(isLoading: true, isSuccess: false, error: '');
      await saveUserUseCase.saveUser(name, bio, fcm);
      state = state.copyWith(isLoading: false, isSuccess: true, error: '');
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }
}

final authDatasourceProvider = Provider(
  (ref) => AuthDatasource(auth: FirebaseAuth.instance),
);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final datasource = ref.read(authDatasourceProvider);
  return AuthRepositoryImpl(datasource: datasource);
});

final sendOtpUseCaseProvider = Provider((ref) {
  final repository = ref.read(authRepositoryProvider);
  return SendOtpUseCase(repository: repository);
});

final verifyOtpUseCaseProvider = Provider((ref) {
  final repository = ref.read(authRepositoryProvider);
  return VerifyOtpUseCase(repository: repository);
});

final saveUserUseCaseProvider = Provider((ref) {
  final repository = ref.read(authRepositoryProvider);
  return SaveUserUseCase(repository: repository);
});

final currentUserProvider = FutureProvider<UserEntity?>((ref) async {
  final repository = ref.read(authRepositoryProvider);
  final useCase = CurrentUserUseCase(repository: repository);
  return await useCase.getCurrentUser();
});

final receiverUserProvider = FutureProvider.family<UserEntity?, String>((
  ref,
  receiverId,
) async {
  final repository = ref.read(authRepositoryProvider);
  final useCase = ReceiverUserUseCase(repository: repository);
  return await useCase.getReceiverUser(receiverId);
});

final authProvider = StateNotifierProvider<AuthProvider, AuthState>((ref) {
  final sendOtpUseCase = ref.watch(sendOtpUseCaseProvider);
  final verifyOtpUseCase = ref.watch(verifyOtpUseCaseProvider);
  final saveUserUseCase = ref.watch(saveUserUseCaseProvider);

  return AuthProvider(
    sendOtpUseCase: sendOtpUseCase,
    verifyOtpUseCase: verifyOtpUseCase,
    saveUserUseCase: saveUserUseCase,
  );
});
