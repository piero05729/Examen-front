import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cliente.dart';
import '../models/plato.dart';
import '../models/pedido.dart';

class ApiService {
  // Para emulador Android usa 10.0.2.2, para dispositivo físico usa la IP de tu PC
  static const String baseUrl = 'http://10.0.2.2:8090/api';

  // Cliente CRUD
  Future<List<Cliente>> getClientes() async {
    final response = await http.get(Uri.parse('$baseUrl/cliente'));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Cliente.fromJson(json)).toList();
    }
    throw Exception('Error al cargar clientes');
  }

  Future<Cliente> getCliente(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/cliente/$id'));
    if (response.statusCode == 200) {
      return Cliente.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al cargar cliente');
  }

  Future<Cliente> createCliente(Cliente cliente) async {
    final response = await http.post(
      Uri.parse('$baseUrl/cliente'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(cliente.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Cliente.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al crear cliente');
  }

  Future<Cliente> updateCliente(int id, Cliente cliente) async {
    final response = await http.put(
      Uri.parse('$baseUrl/cliente/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(cliente.toJson()),
    );
    if (response.statusCode == 200) {
      return Cliente.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al actualizar cliente');
  }

  Future<void> deleteCliente(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/cliente/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar cliente');
    }
  }

  // Plato CRUD
  Future<List<Plato>> getPlatos() async {
    final response = await http.get(Uri.parse('$baseUrl/plato'));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Plato.fromJson(json)).toList();
    }
    throw Exception('Error al cargar platos');
  }

  Future<Plato> getPlato(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/plato/$id'));
    if (response.statusCode == 200) {
      return Plato.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al cargar plato');
  }

  Future<Plato> createPlato(Plato plato) async {
    final response = await http.post(
      Uri.parse('$baseUrl/plato'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(plato.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Plato.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al crear plato');
  }

  Future<Plato> updatePlato(int id, Plato plato) async {
    final response = await http.put(
      Uri.parse('$baseUrl/plato/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(plato.toJson()),
    );
    if (response.statusCode == 200) {
      return Plato.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al actualizar plato');
  }

  Future<void> deletePlato(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/plato/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar plato');
    }
  }

  // Pedido CRUD
  Future<List<Pedido>> getPedidos() async {
    final response = await http.get(Uri.parse('$baseUrl/pedido'));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Pedido.fromJson(json)).toList();
    }
    throw Exception('Error al cargar pedidos');
  }

  Future<Pedido> getPedido(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/pedido/$id'));
    if (response.statusCode == 200) {
      return Pedido.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al cargar pedido');
  }

  Future<Pedido> createPedido(Pedido pedido) async {
    final response = await http.post(
      Uri.parse('$baseUrl/pedido'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(pedido.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Pedido.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al crear pedido');
  }

  Future<Pedido> updatePedido(int id, Pedido pedido) async {
    final response = await http.put(
      Uri.parse('$baseUrl/pedido/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(pedido.toJson()),
    );
    if (response.statusCode == 200) {
      return Pedido.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al actualizar pedido');
  }

  Future<void> deletePedido(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/pedido/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar pedido');
    }
  }
}
