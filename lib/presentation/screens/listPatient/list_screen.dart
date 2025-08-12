import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pruebatecnica/presentation/providers/providers.dart';
import 'package:pruebatecnica/domain/domain.dart';

class ListPatientScreen extends ConsumerStatefulWidget {
  const ListPatientScreen({super.key});

  @override
  ConsumerState<ListPatientScreen> createState() => _ListPatientScreenState();
}

class _ListPatientScreenState extends ConsumerState<ListPatientScreen> {
  int currentPage = 1;
  final int pageSize = 8;

  @override
  Widget build(BuildContext context) {
    final pacientesAsync = ref.watch(patientListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Pacientes'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: pacientesAsync.when(
        data: (pacientes) {
          if (pacientes.isEmpty) {
            return const Center(child: Text('No hay pacientes'));
          }

          final totalPages = (pacientes.length / pageSize).ceil();
          final startIndex = (currentPage - 1) * pageSize;
          final endIndex = (startIndex + pageSize) > pacientes.length
              ? pacientes.length
              : startIndex + pageSize;

          final currentPageItems = pacientes.sublist(startIndex, endIndex);

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: currentPageItems.length,
                  itemBuilder: (context, index) {
                    final p = currentPageItems[index];

                    return PersonCard(
                      primerNombre: p["primerNombre"] ?? '',
                      segundoNombre: p["segundoNombre"] ?? '',
                      primerApellido: p["primerApellido"] ?? '',
                      segundoApellido: p["segundoApellido"] ?? '',
                      tipoDocumento: p["tipoDocumento"] ?? '',
                      numeroDocumento: p["numeroDocumento"] ?? '',
                      type: "paciente",
                      onDeleted: () {
                        // ignore: unused_result
                        ref.refresh(patientListProvider);
                      },
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: currentPage > 1
                        ? () {
                            setState(() {
                              currentPage--;
                            });
                          }
                        : null,
                    child: const Text('Anterior'),
                  ),
                  Text('Página $currentPage de $totalPages'),
                  ElevatedButton(
                    onPressed: currentPage < totalPages
                        ? () {
                            setState(() {
                              currentPage++;
                            });
                          }
                        : null,
                    child: const Text('Siguiente'),
                  ),
                ],
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }
}