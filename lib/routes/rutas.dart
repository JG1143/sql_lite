import 'package:flutter/material.dart';

import '../presentation/screen/editar_screen.dart';
import '../presentation/screen/principal_screen.dart';
import '../presentation/screen/Registro_screen.dart';

class Rutas {
  static const principal = '/';
  static const registrar = '/Registrar';
  static const editar = '/Editar';

  static Map<String, WidgetBuilder> get routes => {
        principal: (context) => const Principal(),
        registrar: (context) => const Registrar(),
        editar: (context) => const Editar(),
      };
}
