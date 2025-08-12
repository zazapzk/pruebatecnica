import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pruebatecnica/presentation/providers/providers.dart';

class PersonCard extends ConsumerWidget {
  final String primerNombre;
  final String segundoNombre;
  final String primerApellido;
  final String segundoApellido;
  final String tipoDocumento;
  final String numeroDocumento;
  final String type;
  final VoidCallback onDeleted;

  const PersonCard({
    super.key,
    required this.primerNombre,
    required this.segundoNombre,
    required this.primerApellido,
    required this.segundoApellido,
    required this.tipoDocumento,
    required this.numeroDocumento,
    required this.type,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nombreCompleto = [
      primerNombre,
      segundoNombre,
      primerApellido,
      segundoApellido
    ].where((e) => e.isNotEmpty).join(' ');

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: const Icon(Icons.person, size: 40),
        title: Text(
          nombreCompleto.isNotEmpty ? nombreCompleto : 'Sin nombre',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Documento: ${tipoDocumento.isNotEmpty ? tipoDocumento : "-"} '
          '${numeroDocumento.isNotEmpty ? numeroDocumento : ""}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Eliminar'),
                content: const Text('¿Seguro que quieres eliminar este registro?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
                  ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Eliminar')),
                ],
              ),
            );

            if (confirm == true) {
              await ref.read(deletePersonProvider(DeleteParams(
                type: type,
                tipoDocumento: tipoDocumento,
                numeroDocumento: numeroDocumento,
              )).future);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Eliminado correctamente')),
              );

              onDeleted();
            }
          },
        ),
      ),
    );
  }
}
