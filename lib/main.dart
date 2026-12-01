import 'package:flutter/material.dart';

import 'routes/rutas.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flutter demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: Rutas.principal,
      routes: Rutas.routes,
    );
  }
}
