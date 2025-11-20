# Restaurant App - Flutter CRUD

Aplicación Flutter completa con CRUD para gestionar Clientes, Platos y Pedidos conectada a tu backend en http://localhost:8080

## Características

✅ CRUD completo para Clientes (Crear, Leer, Actualizar, Eliminar)
✅ CRUD completo para Platos (Crear, Leer, Actualizar, Eliminar)
✅ CRUD completo para Pedidos (Crear, Leer, Actualizar, Eliminar)
✅ Interfaz intuitiva con Material Design
✅ Manejo de errores y mensajes de éxito
✅ Conectado a tu API REST en localhost:8080

## Requisitos Previos

1. Flutter instalado (versión 3.0 o superior)
2. Tu backend corriendo en http://localhost:8080
3. Los endpoints de tu API deben estar activos

## Instalación y Ejecución

1. Navega a la carpeta del proyecto:
```bash
cd restaurant_app
```

2. Instala las dependencias:
```bash
flutter pub get
```

3. Asegúrate de que tu backend esté corriendo en http://localhost:8080

4. Ejecuta la aplicación:
```bash
flutter run
```

## Estructura del Proyecto

```
lib/
├── models/
│   ├── cliente.dart      # Modelo de Cliente
│   ├── plato.dart        # Modelo de Plato
│   └── pedido.dart       # Modelo de Pedido
├── services/
│   └── api_service.dart  # Servicio para llamadas HTTP
├── screens/
│   ├── clientes_screen.dart  # Pantalla CRUD de Clientes
│   ├── platos_screen.dart    # Pantalla CRUD de Platos
│   └── pedidos_screen.dart   # Pantalla CRUD de Pedidos
└── main.dart             # Punto de entrada de la app
```

## Endpoints Utilizados

### Clientes
- GET /api/cliente - Listar todos
- GET /api/cliente/{id} - Obtener uno
- POST /api/cliente - Crear
- PUT /api/cliente/{id} - Actualizar
- DELETE /api/cliente/{id} - Eliminar

### Platos
- GET /api/plato - Listar todos
- GET /api/plato/{id} - Obtener uno
- POST /api/plato - Crear
- PUT /api/plato/{id} - Actualizar
- DELETE /api/plato/{id} - Eliminar

### Pedidos
- GET /api/pedido - Listar todos
- GET /api/pedido/{id} - Obtener uno
- POST /api/pedido - Crear
- PUT /api/pedido/{id} - Actualizar
- DELETE /api/pedido/{id} - Eliminar

## Uso de la Aplicación

1. **Pantalla Principal**: Selecciona entre Clientes, Platos o Pedidos
2. **Crear**: Presiona el botón flotante (+) en cualquier pantalla
3. **Editar**: Presiona el ícono de lápiz en cualquier elemento
4. **Eliminar**: Presiona el ícono de basura en cualquier elemento
5. **Actualizar lista**: Los datos se recargan automáticamente después de cada operación

## Notas Importantes

- La aplicación usa http://localhost:8080 como URL base
- Si tu backend usa un puerto diferente, modifica la constante `baseUrl` en `lib/services/api_service.dart`
- Asegúrate de que tu backend acepte peticiones CORS desde localhost
- Los modelos están diseñados para ser flexibles con los datos del backend

## Solución de Problemas

Si tienes problemas de conexión:
1. Verifica que el backend esté corriendo
2. Verifica que los endpoints respondan correctamente
3. Revisa la consola de Flutter para ver los errores específicos
4. Si usas un emulador Android, usa `http://10.0.2.2:8080` en lugar de `localhost:8080`

## Dependencias

- flutter: SDK de Flutter
- http: ^1.1.0 - Para peticiones HTTP
- provider: ^6.1.1 - Para gestión de estado (preparado para uso futuro)
