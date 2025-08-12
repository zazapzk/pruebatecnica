import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pruebatecnica/presentation/providers/authProvider/authState.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access_token");

    if (token != null && token.isNotEmpty) {
      state = state.copyWith(token: token, isLoggedIn: true);
    }
  }

  Future<void> login(String username, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final url = Uri.parse(
        "http://3.142.35.195:5000/clinica/api/authenticate",
      );

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {"username": username, "password": password},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data["access_token"];

        if (token == null) {
          throw Exception("Token no encontrado en la respuesta");
        }

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("access_token", token);

        state = state.copyWith(
          isLoading: false,
          token: token,
          isLoggedIn: true,
        );
      } else {
        throw Exception("Error en login: ${response.statusCode}");
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("access_token");

    state = AuthState();
  }
}
