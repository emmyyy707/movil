import 'package:flutter/foundation.dart';
import 'package:movilsurtitela/domain/entities/cliente.dart';
import 'package:movilsurtitela/domain/entities/producto.dart';
import 'package:movilsurtitela/domain/entities/pedido.dart';
import 'package:movilsurtitela/domain/entities/abono.dart';
import 'package:movilsurtitela/domain/entities/produccion.dart';
import 'package:movilsurtitela/domain/entities/domicilio.dart';
import 'package:movilsurtitela/domain/entities/devolucion.dart';

class DataProvider extends ChangeNotifier {
  List<Cliente> _clientes = [];
  List<Producto> _productos = [];
  List<Pedido> _pedidos = [];
  List<Abono> _abonos = [];
  List<ProcesoProduccion> _procesosProduccion = [];
  List<Domicilio> _domicilios = [];
  List<Devolucion> _devoluciones = [];

  List<Cliente> get clientes => _clientes;
  List<Producto> get productos => _productos;
  List<Pedido> get pedidos => _pedidos;
  List<Abono> get abonos => _abonos;
  List<ProcesoProduccion> get procesosProduccion => _procesosProduccion;
  List<Domicilio> get domicilios => _domicilios;
  List<Devolucion> get devoluciones => _devoluciones;

  DataProvider();

  double get ventasDelMes {
    final now = DateTime.now();
    final inicioMes = DateTime(now.year, now.month, 1);
    return _pedidos
        .where((p) => p.fechaCreacion.isAfter(inicioMes))
        .fold(0.0, (sum, p) => sum + p.total);
  }

  double get ventasHoy {
    final now = DateTime.now();
    final inicioDia = DateTime(now.year, now.month, now.day);
    return _pedidos
        .where((p) => p.fechaCreacion.isAfter(inicioDia))
        .fold(0.0, (sum, p) => sum + p.total);
  }

  int get clientesActivos => _clientes.length;

  int get pedidosEnProduccion => _pedidos
      .where((p) =>
          p.estado != EstadoPedido.entregado &&
          p.estado != EstadoPedido.cancelado)
      .length;

  int get pedidosCompletados => _pedidos
      .where((p) => p.estado == EstadoPedido.entregado)
      .length;

  double get saldoPendiente {
    return _pedidos.fold(0.0, (sum, p) => sum + p.saldo);
  }

  int get productosStockBajo {
    return _productos.where((p) => p.stock < 20).length;
  }

  int get domiciliosPendientes {
    return _domicilios.where((d) => d.estado == EstadoDomicilio.pendiente).length;
  }

  List<Pedido> get pedidosRecientes {
    final sorted = List<Pedido>.from(_pedidos);
    sorted.sort((a, b) => b.fechaCreacion.compareTo(a.fechaCreacion));
    return sorted.take(5).toList();
  }

  void addCliente(Cliente cliente) {
  }

  void updateCliente(Cliente cliente) {
  }

  void deleteCliente(String id) {
  }

  void addPedido(Pedido pedido) {
  }

  void updatePedidoEstado(String pedidoId, EstadoPedido nuevoEstado) {
  }

  void addAbono(Abono abono) {
  }

  void updateDomicilioEstado(String domicilioId, EstadoDomicilio nuevoEstado) {
  }

  void asignarRepartidor(String domicilioId, String repartidorId, String repartidorNombre) {
  }

  void updateDevolucionEstado(String devolucionId, EstadoDevolucion nuevoEstado, String? resolucion) {
  }

  void addProducto(Producto producto) {
  }

  void updateProductoStock(String productoId, Map<String, int> nuevoStockPorTalla) {
  }
}
