import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

final doctorCreateProvider =
    StateNotifierProvider<doctorCreateNotifier, AsyncValue<void>>((ref) {
  return doctorCreateNotifier();
});

class doctorCreateNotifier extends StateNotifier<AsyncValue<void>> {
  doctorCreateNotifier() : super(const AsyncValue.data(null));

  Future<void> createdoctor({
    required String tipoDocumento,
    required String numeroDocumento,
    required String fechaExpedicionDocumento,
    required String primerNombre,
    String? segundoNombre,
    String? primerApellido,
    String? segundoApellido,
  }) async {
    state = const AsyncValue.loading();

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      if (token == null) {
        throw Exception('No se encontró el token');
      }

      final url = Uri.parse('http://3.142.35.195:5000/clinica/api/medico/');

      final body = {
        "tipoDocumento": tipoDocumento,
        "numeroDocumento": numeroDocumento,
        "primerNombre": primerNombre,
        "segundoNombre": segundoNombre,
        "primerApellido": primerApellido,
        "segundoApellido": segundoApellido,
      };

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        state = const AsyncValue.data(null);
      } else {
        throw Exception(
          'Error al crear paciente: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
