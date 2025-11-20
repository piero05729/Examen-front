import 'package:flutter/material.dart';
import '../models/plato.dart';
import '../services/api_service.dart';

class PlatosScreen extends StatefulWidget {
  const PlatosScreen({super.key});

  @override
  State<PlatosScreen> createState() => _PlatosScreenState();
}

class _PlatosScreenState extends State<PlatosScreen> {
  final ApiService _apiService = ApiService();
  List<Plato> _platos = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadPlatos();
  }

  Future<void> _loadPlatos() async {
    setState(() => _isLoading = true);
    try {
      final platos = await _apiService.getPlatos();
      setState(() => _platos = platos);
    } catch (e) {
      _showError('Error al cargar platos: $e');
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

  Future<void> _deletePlato(int? id) async {
    if (id == null) {
      _showError('ID de plato no válido');
      return;
    }
    try {
      await _apiService.deletePlato(id);
      _showSuccess('Plato eliminado');
      _loadPlatos();
    } catch (e) {
      _showError('Error al eliminar: $e');
    }
  }

  void _showPlatoDialog([Plato? plato]) {
    final nombreController = TextEditingController(text: plato?.nombre ?? '');
    final descripcionController = TextEditingController(text: plato?.descripcion ?? '');
    final precioController = TextEditingController(text: plato?.precio.toString() ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(plato == null ? 'Nuevo Plato' : 'Editar Plato'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              TextField(
                controller: descripcionController,
                decoration: const InputDecoration(labelText: 'Descripción'),
              ),
              TextField(
                controller: precioController,
                decoration: const InputDecoration(labelText: 'Precio'),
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
              final nuevoPlato = Plato(
                id: plato?.id,
                nombre: nombreController.text,
                descripcion: descripcionController.text,
                precio: double.tryParse(precioController.text) ?? 0.0,
              );

              try {
                if (plato == null) {
                  await _apiService.createPlato(nuevoPlato);
                  _showSuccess('Plato creado');
                } else {
                  if (plato.id == null) {
                    _showError('ID de plato no válido');
                    return;
                  }
                  await _apiService.updatePlato(plato.id!, nuevoPlato);
                  _showSuccess('Plato actualizado');
                }
                Navigator.pop(context);
                _loadPlatos();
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
        title: const Text('Platos'),
        backgroundColor: Colors.orange,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _platos.isEmpty
              ? const Center(child: Text('No hay platos'))
              : ListView.builder(
                  itemCount: _platos.length,
                  itemBuilder: (context, index) {
                    final plato = _platos[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(plato.nombre),
                        subtitle: Text('${plato.descripcion}\n\$${plato.precio.toStringAsFixed(2)}'),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showPlatoDialog(plato),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                if (plato.id != null) {
                                  _deletePlato(plato.id);
                                } else {
                                  _showError('ID de plato no válido');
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
        onPressed: () => _showPlatoDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
