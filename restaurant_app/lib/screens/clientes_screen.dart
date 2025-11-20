import 'package:flutter/material.dart';
import '../models/cliente.dart';
import '../services/api_service.dart';

class ClientesScreen extends StatefulWidget {
  const ClientesScreen({super.key});

  @override
  State<ClientesScreen> createState() => _ClientesScreenState();
}

class _ClientesScreenState extends State<ClientesScreen> {
  final ApiService _apiService = ApiService();
  List<Cliente> _clientes = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadClientes();
  }

  Future<void> _loadClientes() async {
    setState(() => _isLoading = true);
    try {
      final clientes = await _apiService.getClientes();
      setState(() => _clientes = clientes);
    } catch (e) {
      _showError('Error al cargar clientes: $e');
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

  Future<void> _deleteCliente(int? id) async {
    if (id == null) {
      _showError('ID de cliente no válido');
      return;
    }
    try {
      await _apiService.deleteCliente(id);
      _showSuccess('Cliente eliminado');
      _loadClientes();
    } catch (e) {
      _showError('Error al eliminar: $e');
    }
  }

  void _showClienteDialog([Cliente? cliente]) {
    final nombreController = TextEditingController(text: cliente?.nombre ?? '');
    final telefonoController = TextEditingController(text: cliente?.telefono ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(cliente == null ? 'Nuevo Cliente' : 'Editar Cliente'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              TextField(
                controller: telefonoController,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                keyboardType: TextInputType.phone,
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
              final nuevoCliente = Cliente(
                id: cliente?.id,
                nombre: nombreController.text,
                telefono: telefonoController.text,
              );

              try {
                if (cliente == null) {
                  await _apiService.createCliente(nuevoCliente);
                  _showSuccess('Cliente creado');
                } else {
                  if (cliente.id == null) {
                    _showError('ID de cliente no válido');
                    return;
                  }
                  await _apiService.updateCliente(cliente.id!, nuevoCliente);
                  _showSuccess('Cliente actualizado');
                }
                Navigator.pop(context);
                _loadClientes();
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
        title: const Text('Clientes'),
        backgroundColor: Colors.blue,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _clientes.isEmpty
              ? const Center(child: Text('No hay clientes'))
              : ListView.builder(
                  itemCount: _clientes.length,
                  itemBuilder: (context, index) {
                    final cliente = _clientes[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(cliente.nombre),
                        subtitle: Text('Teléfono: ${cliente.telefono}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showClienteDialog(cliente),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                if (cliente.id != null) {
                                  _deleteCliente(cliente.id);
                                } else {
                                  _showError('ID de cliente no válido');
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
        onPressed: () => _showClienteDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
