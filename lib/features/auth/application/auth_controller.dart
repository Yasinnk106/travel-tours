import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

enum AuthStatus { signedOut, loading, authenticated }

class AuthState {
  const AuthState({required this.status, this.email, this.displayName});

  final AuthStatus status;
  final String? email;
  final String? displayName;

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState(status: AuthStatus.signedOut);

  Future<void> signInWithEmail({
    required String email,
    required String password,
    bool rememberSession = true,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final displayName = _displayNameFromEmail(normalizedEmail);

    state = AuthState(
      status: AuthStatus.loading,
      email: normalizedEmail,
      displayName: displayName,
    );

    await Future<void>.delayed(const Duration(milliseconds: 450));

    state = AuthState(
      status: AuthStatus.authenticated,
      email: normalizedEmail,
      displayName: displayName,
    );
  }

  Future<void> quickDemoAccess() async {
    state = const AuthState(
      status: AuthStatus.loading,
      email: 'alex@travelandtours.com',
      displayName: 'Alex Traveler',
    );

    await Future<void>.delayed(const Duration(milliseconds: 350));

    state = const AuthState(
      status: AuthStatus.authenticated,
      email: 'alex@travelandtours.com',
      displayName: 'Alex Traveler',
    );
  }

  void signOut() {
    state = const AuthState(status: AuthStatus.signedOut);
  }

  String _displayNameFromEmail(String email) {
    final localPart = email.split('@').first.replaceAll(RegExp(r'[._-]+'), ' ');
    final words = localPart
        .split(' ')
        .where((word) => word.isNotEmpty)
        .take(2)
        .map(_capitalize)
        .toList();

    if (words.isEmpty) {
      return 'Traveler';
    }

    return words.join(' ');
  }

  String _capitalize(String value) {
    if (value.isEmpty) {
      return value;
    }

    return '${value[0].toUpperCase()}${value.substring(1)}';
  }
}
