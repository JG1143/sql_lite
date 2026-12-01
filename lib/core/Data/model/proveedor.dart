class Proveedor {
  
  final int? id;
  final String nombre;
  final String telefono;
  final String correo;

  const Proveedor({
    this.id,
    required this.nombre,
    required this.telefono,
    required this.correo,
  });


  factory Proveedor.fromMap(Map<String, Object?> map) {
    return Proveedor(
      id: map['id'] as int?,
      nombre: map['nombres'] as String,
      telefono: map['apellidos'] as String,
      correo: map['fecha_nac'] as String,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'nombres': nombre,
      'apellidos': telefono,
      'fecha_nac': correo,
    };
  }
}
