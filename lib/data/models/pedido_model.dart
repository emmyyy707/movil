import 'package:movilsurtitela/domain/entities/pedido.dart';

class PedidoModel extends Pedido {
  PedidoModel({
    required super.id,
    required super.clienteId,
    required super.clienteNombre,
    required super.items,
    required super.total,
    required super.abonado,
    required super.saldo,
    required super.estado,
    required super.fechaCreacion,
    required super.fechaEntregaEstimada,
    required super.asesorId,
    required super.asesorNombre,
    super.observaciones,
  });

  factory PedidoModel.fromJson(Map<String, dynamic> json) {
    return PedidoModel(
      id: json['id']?.toString() ?? json['numero']?.toString() ?? '',
      clienteId: json['clienteId']?.toString() ?? json['cliente']?.toString() ?? '',
      clienteNombre: json['clienteNombre'] ?? json['cliente']?['nombre'] ?? '',
      items: (json['items'] as List? ?? json['itemsList'] as List? ?? [])
          .map((i) => ItemPedido.fromJson(i))
          .toList(),
      total: (json['total'] ?? 0).toDouble(),
      abonado: (json['abonado'] ?? 0).toDouble(),
      saldo: (json['saldo'] ?? json['total'] ?? 0).toDouble() - (json['abonado'] ?? 0).toDouble(),
      estado: _parseEstado(json['estado'] ?? 'Nuevo'),
      fechaCreacion: json['fecha'] != null
          ? DateTime.parse(json['fecha'])
          : json['fechaCreacion'] != null
              ? DateTime.parse(json['fechaCreacion'])
              : DateTime.now(),
      fechaEntregaEstimada: json['fechaEntregaEstimada'] != null
          ? DateTime.parse(json['fechaEntregaEstimada'])
          : DateTime.now().add(const Duration(days: 7)),
      asesorId: json['asesorId']?.toString() ?? json['asesor']?.toString() ?? '',
      asesorNombre: json['asesorNombre'] ?? json['asesor']?['nombre'] ?? '',
      observaciones: json['observaciones'],
    );
  }

  static EstadoPedido _parseEstado(String value) {
    final normalized = value.toLowerCase().replaceAll(' ', '_').replaceAll('-', '_');
    for (final estado in EstadoPedido.values) {
      if (estado.name == normalized) return estado;
    }
    if (normalized.contains('nuevo')) return EstadoPedido.recibido;
    if (normalized.contains('produccion')) return EstadoPedido.enProduccion;
    if (normalized.contains('listo')) return EstadoPedido.listo;
    if (normalized.contains('despachado')) return EstadoPedido.despachado;
    if (normalized.contains('camino')) return EstadoPedido.enCamino;
    if (normalized.contains('entregado')) return EstadoPedido.entregado;
    if (normalized.contains('cancelado')) return EstadoPedido.cancelado;
    return EstadoPedido.recibido;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clienteId': clienteId,
      'clienteNombre': clienteNombre,
      'items': items.map((i) => i.toJson()).toList(),
      'total': total,
      'abonado': abonado,
      'saldo': saldo,
      'estado': estado.name,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'fechaEntregaEstimada': fechaEntregaEstimada.toIso8601String(),
      'asesorId': asesorId,
      'asesorNombre': asesorNombre,
      'observaciones': observaciones,
    };
  }
}
