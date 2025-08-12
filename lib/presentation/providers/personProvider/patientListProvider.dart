import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

final patientListProvider = FutureProvider<List<dynamic>>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('access_token');

  if (token == null) {
    throw Exception('No se encontró el token');
  }

  final url = Uri.parse('http://3.142.35.195:5000/clinica/api/paciente');

  final response = await http.get(
    url,
    headers: {
      'Authorization': 'Bearer $token',
    },
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body) as List<dynamic>;
    return data;
  } else {
    throw Exception('Error al obtener pacientes: ${response.statusCode}');
  }
});
