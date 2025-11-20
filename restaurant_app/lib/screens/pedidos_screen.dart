import 'package:flutter/material.dart';
import '../models/pedido.dart';
import '../services/api_service.dart';

class PedidosScreen extends StatefulWidget {
  const PedidosScreen({super.key});

  @override
  State<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends State<PedidosScreen> {
  final ApiService _apiService = ApiService();
  List<Pedido> _pedidos = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadPedidos();
  }

  Future<void> _loadPedidos() async {
    setState(() => _isLoading = true);
    try {
      final pedidos = await _apiService.getPedidos();
      setState(() => _pedidos = pedidos);
    } catch (e) {
      _showError('Error al cargar pedidos: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  Future<void> _deletePedido(int? id) async {
    if (id == null) {
      _showError('ID de pedido no válido');
      return;
    }
    try {
      await _apiService.deletePedido(id);
      _showSuccess('Pedido eliminado');
      _loadPedidos();
    } catch (e) {
      _showError('Error al eliminar: $e');
    }
  }

  void _showPedidoDialog([Pedido? pedido]) {
    final numeroMesaController = TextEditingController(text: pedido?.numeroMesa.toString() ?? '');
    final clienteIdController = TextEditingController(text: pedido?.clienteId?.toString() ?? '');
    final platoIdController = TextEditingController(text: pedido?.platoId?.toString() ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(pedido == null ? 'Nuevo Pedido' : 'Editar Pedido'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: numeroMesaController,
                decoration: const InputDecoration(labelText: 'Número de Mesa'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: clienteIdController,
                decoration: const InputDecoration(labelText: 'ID Cliente'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: platoIdController,
                decoration: const InputDecoration(labelText: 'ID Plato'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final nuevoPedido = Pedido(
                id: pedido?.id,
                numeroMesa: int.tryParse(numeroMesaController.text) ?? 1,
                clienteId: int.tryParse(clienteIdController.text),
                platoId: int.tryParse(platoIdController.text),
              );

              try {
                if (pedido == null) {
                  await _apiService.createPedido(nuevoPedido);
                  _showSuccess('Pedido creado');
                } else {
                  if (pedido.id == null) {
                    _showError('ID de pedido no válido');
                    return;
                  }
                  await _apiService.updatePedido(pedido.id!, nuevoPedido);
                  _showSuccess('Pedido actualizado');
                }
                Navigator.pop(context);
                _loadPedidos();
              } catch (e) {
                _showError('Error: $e');
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos'),
        backgroundColor: Colors.green,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _pedidos.isEmpty
              ? const Center(child: Text('No hay pedidos'))
              : ListView.builder(
                  itemCount: _pedidos.length,
                  itemBuilder: (context, index) {
                    final pedido = _pedidos[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text('Mesa ${pedido.numeroMesa}'),
                        subtitle: Text(
                          'Cliente: ${pedido.cliente?.nombre ?? "ID ${pedido.clienteId}"}\n'
                          'Plato: ${pedido.plato?.nombre ?? "ID ${pedido.platoId}"}',
                        ),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showPedidoDialog(pedido),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                if (pedido.id != null) {
                                  _deletePedido(pedido.id);
                                } else {
                                  _showError('ID de pedido no válido');
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPedidoDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
