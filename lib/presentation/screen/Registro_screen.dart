import 'package:flutter/material.dart';
import '../../core/services/usuarios.dart';
import '../../core/Data/model/proveedor.dart';
import '../../routes/rutas.dart';

class Registrar extends StatefulWidget {
  const Registrar({super.key});

  @override
  State<Registrar> createState() => _RegistrarState();
}

class _RegistrarState extends State<Registrar> {
  final TextEditingController cntNombre = TextEditingController();
  final TextEditingController cntTelefono= TextEditingController();
  final TextEditingController cntcorreo = TextEditingController();
 
  @override
  void dispose() {
    cntNombre.dispose();
    cntTelefono.dispose();
    cntcorreo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar')),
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
              decoration: const InputDecoration(hintText: 'Digite Apellidos'),
            ),
            TextField(
              controller: cntcorreo,
              decoration: const InputDecoration(hintText: 'Digite Fecha'),
            ),
            ElevatedButton(
              onPressed: registrarUsuario,
              child: const Text('Registrar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> registrarUsuario() async {
    final proveedor= Proveedor(
      nombre: cntNombre.text,
      telefono: cntTelefono.text,
      correo: cntcorreo.text
    );
    await ProveedorService.registrar(proveedor);
    if (mounted) mostrarAlerta();
  }

  void mostrarAlerta() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mensaje'),
        content: const Text('Se registro el usuario'),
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
