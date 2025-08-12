import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pruebatecnica/presentation/providers/providers.dart';
import 'package:pruebatecnica/domain/domain.dart';

class ListDoctorScreen extends ConsumerStatefulWidget {
  const ListDoctorScreen({super.key});

  @override
  ConsumerState<ListDoctorScreen> createState() => _ListDoctorScreenState();
}

class _ListDoctorScreenState extends ConsumerState<ListDoctorScreen> {
  int currentPage = 1;
  final int pageSize = 8;

  @override
  Widget build(BuildContext context) {
    final doctoresAsync = ref.watch(doctorListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Doctores'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: doctoresAsync.when(
        data: (doctores) {
          if (doctores.isEmpty) {
            return const Center(child: Text('No hay doctores'));
          }

          final totalPages = (doctores.length / pageSize).ceil();
          final startIndex = (currentPage - 1) * pageSize;
          final endIndex = (startIndex + pageSize) > doctores.length
              ? doctores.length
              : startIndex + pageSize;

          final currentPageItems = doctores.sublist(startIndex, endIndex);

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
                      type: "medico",
                      onDeleted: () {
                        // ignore: unused_result
                        ref.refresh(doctorListProvider);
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
