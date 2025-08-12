import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pruebatecnica/presentation/providers/authProvider/authNotifier.dart';
import 'package:pruebatecnica/presentation/providers/authProvider/authState.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
