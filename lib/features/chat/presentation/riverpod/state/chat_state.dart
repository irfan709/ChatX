class ChatState {
  final bool isLoading;
  final bool isLoaded;
  final String error;

  ChatState({
    required this.isLoading,
    required this.isLoaded,
    required this.error,
  });

  factory ChatState.initial() =>
      ChatState(isLoading: false, isLoaded: false, error: '');

  ChatState copyWith({bool? isLoading, bool? isLoaded, String? error}) {
    return ChatState(
      isLoading: isLoading ?? this.isLoading,
      isLoaded: isLoaded ?? this.isLoaded,
      error: error ?? this.error,
    );
  }
}
