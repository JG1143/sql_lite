import 'package:flutter/material.dart';

import '../../core/services/usuarios.dart';
import '../../core/Data/model/proveedor.dart';
import '../../routes/rutas.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  List<Proveedor> proveedores = [];

  Future<void> getLista() async {
    final infoUsers = await ProveedorService.listar();
    if (!mounted) return;
    setState(() {
      proveedores = infoUsers;
    });
  }

  @override
  void initState() {
    super.initState();
    getLista();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listado')),
      body: ListView.builder(
        itemCount: proveedores.length,
        itemBuilder: (context, index) {
          final proveedor = proveedores[index];
          return Card(
            color: Colors.grey.shade600,
            margin: const EdgeInsets.all(3),
            child: ListTile(
              title: Text(
                proveedor.nombre,
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                proveedor.telefono,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  Rutas.editar,
                  arguments: proveedor,
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, Rutas.registrar);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
