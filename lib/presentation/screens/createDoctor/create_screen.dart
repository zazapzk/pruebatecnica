import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pruebatecnica/presentation/providers/providers.dart';
import 'package:go_router/go_router.dart';

class CreateDoctorScreen extends ConsumerStatefulWidget {
  const CreateDoctorScreen({super.key});

  @override
  ConsumerState<CreateDoctorScreen> createState() => _CreateDoctorScreenState();
}

class _CreateDoctorScreenState extends ConsumerState<CreateDoctorScreen> {
  final _formKey = GlobalKey<FormState>();

  final _tipoDocCtrl = TextEditingController();
  final _numDocCtrl = TextEditingController();
  final _fechaCtrl = TextEditingController();
  final _primerNombreCtrl = TextEditingController();
  final _segundoNombreCtrl = TextEditingController();
  final _primerApellidoCtrl = TextEditingController();
  final _segundoApellidoCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(doctorCreateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear doctor'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _tipoDocCtrl, decoration: const InputDecoration(labelText: 'Tipo Documento')),
              TextFormField(controller: _numDocCtrl, decoration: const InputDecoration(labelText: 'Número Documento')),
              TextFormField(controller: _primerNombreCtrl, decoration: const InputDecoration(labelText: 'Primer Nombre')),
              TextFormField(controller: _segundoNombreCtrl, decoration: const InputDecoration(labelText: 'Segundo Nombre')),
              TextFormField(controller: _primerApellidoCtrl, decoration: const InputDecoration(labelText: 'Primer Apellido')),
              TextFormField(controller: _segundoApellidoCtrl, decoration: const InputDecoration(labelText: 'Segundo Apellido')),
              const SizedBox(height: 20),
              state.isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        await ref.read(doctorCreateProvider.notifier).createdoctor(
                              tipoDocumento: _tipoDocCtrl.text,
                              numeroDocumento: _numDocCtrl.text,
                              fechaExpedicionDocumento: _fechaCtrl.text,
                              primerNombre: _primerNombreCtrl.text,
                              segundoNombre: _segundoNombreCtrl.text.isEmpty ? null : _segundoNombreCtrl.text,
                              primerApellido: _primerApellidoCtrl.text,
                              segundoApellido: _segundoApellidoCtrl.text.isEmpty ? null : _segundoApellidoCtrl.text,
                            );

                        ref.invalidate(doctorListProvider);

                        if (!mounted) return;
                        context.go('/doctor/list');
                      },
                      child: const Text('Guardar'),
                    ),
              if (state.hasError)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(state.error.toString(), style: const TextStyle(color: Colors.red)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
