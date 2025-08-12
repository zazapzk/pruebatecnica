import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

final deletePersonProvider = FutureProvider.family<void, DeleteParams>((ref, params) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('access_token');

  if (token == null) throw Exception('No se encontró el token');

  final baseUrl = 'http://3.142.35.195:5000/clinica/api';
  final url = Uri.parse('$baseUrl/${params.type}');

  final response = await http.delete(
    url,
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'tipoDocumento': params.tipoDocumento,
      'numeroDocumento': params.numeroDocumento,
    }),
  );

  if (response.statusCode != 200) {
    throw Exception('Error al eliminar: ${response.statusCode} - ${response.body}');
  }
});

class DeleteParams {
  final String type;
  final String tipoDocumento;
  final String numeroDocumento;

  DeleteParams({
    required this.type,
    required this.tipoDocumento,
    required this.numeroDocumento,
  });
}
