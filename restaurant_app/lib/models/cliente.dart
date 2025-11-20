class Cliente {
  int? id;
  String nombre;
  String telefono;

  Cliente({
    this.id,
    required this.nombre,
    required this.telefono,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      id: json['idCliente'],
      nombre: json['nombre'] ?? '',
      telefono: json['telefono'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'idCliente': id,
      'nombre': nombre,
      'telefono': telefono,
    };
  }
}
