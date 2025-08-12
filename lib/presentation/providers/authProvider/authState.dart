class AuthState {
  final bool isLoading;
  final String? error;
  final String? token;
  final bool isLoggedIn;

  AuthState({
    this.isLoading = false,
    this.error,
    this.token,
    this.isLoggedIn = false,
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    String? token,
    bool? isLoggedIn,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      token: token ?? this.token,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}
