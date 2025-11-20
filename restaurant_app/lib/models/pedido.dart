import 'cliente.dart';
import 'plato.dart';

class Pedido {
  int? id;
  int numeroMesa;
  Cliente? cliente;
  Plato? plato;
  int? clienteId;
  int? platoId;

  Pedido({
    this.id,
    required this.numeroMesa,
    this.cliente,
    this.plato,
    this.clienteId,
    this.platoId,
  });

  factory Pedido.fromJson(Map<String, dynamic> json) {
    return Pedido(
      id: json['idPedido'],
      numeroMesa: json['numeroMesa'] ?? 0,
      cliente: json['cliente'] != null ? Cliente.fromJson(json['cliente']) : null,
      plato: json['plato'] != null ? Plato.fromJson(json['plato']) : null,
      clienteId: json['cliente']?['idCliente'],
      platoId: json['plato']?['idPlato'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'idPedido': id,
      'numeroMesa': numeroMesa,
      'cliente': {'idCliente': clienteId},
      'plato': {'idPlato': platoId},
    };
  }
}
