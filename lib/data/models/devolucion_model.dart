import 'package:movilsurtitela/domain/entities/devolucion.dart';

class DevolucionModel extends Devolucion {
  DevolucionModel({
    required super.id,
    required super.pedidoId,
    required super.clienteNombre,
    required super.motivo,
    required super.productos,
    required super.estado,
    super.evidencia,
    required super.fechaSolicitud,
    super.resolucion,
  });

  factory DevolucionModel.fromJson(Map<String, dynamic> json) {
    return DevolucionModel(
      id: json['id']?.toString() ?? '',
      pedidoId: json['pedidoId']?.toString() ?? json['orderId']?.toString() ?? '',
      clienteNombre: json['clienteNombre'] ?? json['cliente']?['nombre'] ?? '',
      motivo: json['motivo'] ?? json['reason'] ?? '',
      productos: (json['productos'] as List? ?? json['items'] as List? ?? [])
          .map((p) => ProductoDevolucion.fromJson(p))
          .toList(),
      estado: _parseEstado(json['estado'] ?? json['status'] ?? 'solicitada'),
      evidencia: json['evidencia'] ?? json['evidence'],
      fechaSolicitud: json['fechaSolicitud'] != null
          ? DateTime.parse(json['fechaSolicitud'])
          : json['requestDate'] != null
              ? DateTime.parse(json['requestDate'])
              : DateTime.now(),
      resolucion: json['resolucion'] ?? json['resolution'],
    );
  }

  static EstadoDevolucion _parseEstado(String value) {
    final normalized = value.toLowerCase();
    for (final estado in EstadoDevolucion.values) {
      if (estado.name == normalized) return estado;
    }
    if (normalized.contains('solicitada')) return EstadoDevolucion.solicitada;
    if (normalized.contains('revision')) return EstadoDevolucion.enRevision;
    if (normalized.contains('aprobada')) return EstadoDevolucion.aprobada;
    if (normalized.contains('rechazada')) return EstadoDevolucion.rechazada;
    if (normalized.contains('completada')) return EstadoDevolucion.completada;
    return EstadoDevolucion.solicitada;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pedidoId': pedidoId,
      'clienteNombre': clienteNombre,
      'motivo': motivo,
      'productos': productos.map((p) => p.toJson()).toList(),
      'estado': estado.name,
      'evidencia': evidencia,
      'fechaSolicitud': fechaSolicitud.toIso8601String(),
      'resolucion': resolucion,
    };
  }
}
