class AuthState {
  final bool isLoading;
  final bool isSuccess;
  final String error;

  AuthState({
    required this.isLoading,
    required this.isSuccess,
    required this.error,
  });

  factory AuthState.initial() =>
      AuthState(isLoading: false, isSuccess: false, error: '');

  AuthState copyWith({bool? isLoading, bool? isSuccess, String? error}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
    );
  }
}
