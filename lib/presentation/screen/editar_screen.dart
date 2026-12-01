import 'package:flutter/material.dart';

import '../../core/services/usuarios.dart';
import '../../core/Data/model/proveedor.dart';
import '../../routes/rutas.dart';

class Editar extends StatefulWidget {
  const Editar({super.key});

  @override
  State<Editar> createState() => _EditarState();
}

class _EditarState extends State<Editar> {
  final TextEditingController cntNombre = TextEditingController();
  final TextEditingController cntTelefono = TextEditingController();
  final TextEditingController cntCorreo = TextEditingController();

  Proveedor?proveedor;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (proveedor != null) return;
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is! Proveedor) {
      throw ArgumentError('Se requiere un Usuario para abrir la pantalla');
    }

    proveedor = arguments;
    cntNombre.text = arguments.nombre;
    cntTelefono.text = arguments.telefono;
    cntCorreo.text = arguments.correo;
  }

  @override
  void dispose() {
    cntNombre.dispose();
    cntTelefono.dispose();
    cntCorreo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar')),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: cntNombre,
              decoration: const InputDecoration(hintText: 'Digite Nombres'),
            ),
           
            TextField(
              controller: cntTelefono,
              decoration: const InputDecoration(hintText: 'Digite telefono'),
            ),
            TextField(
              controller: cntCorreo,
              decoration: const InputDecoration(hintText: 'Digite correo'),
            ),
            ElevatedButton(
              onPressed: editarProveedor,
              child: const Text('Editar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> editarProveedor() async {
    final proveedorActual = proveedor!;
    final proveedorEditado = Proveedor(
      id: proveedorActual.id,
      nombre: cntNombre.text,
      telefono: cntTelefono.text,
      correo: cntCorreo.text,
    );
    await ProveedorService.actualizar(proveedorEditado);
    if (mounted) mostrarAlerta();
  }

  void mostrarAlerta() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mensaje'),
        content: const Text('Se registro el proveedor'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                Rutas.principal,
                (route) => false,
              );
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }
}
