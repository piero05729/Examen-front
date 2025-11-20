class Plato {
  int? id;
  String nombre;
  String descripcion;
  double precio;

  Plato({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
  });

  factory Plato.fromJson(Map<String, dynamic> json) {
    return Plato(
      id: json['idPlato'],
      nombre: json['nombre'] ?? '',
      descripcion: json['descripcion'] ?? '',
      precio: (json['precio'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'idPlato': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
    };
  }
}
