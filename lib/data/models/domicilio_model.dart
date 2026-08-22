import 'package:movilsurtitela/domain/entities/domicilio.dart';

class DomicilioModel extends Domicilio {
  DomicilioModel({
    required super.id,
    required super.pedidoId,
    required super.clienteNombre,
    required super.direccion,
    required super.ciudad,
    super.repartidorId,
    super.repartidorNombre,
    required super.estado,
    super.fechaAsignacion,
    super.fechaEntrega,
    super.observaciones,
  });

  factory DomicilioModel.fromJson(Map<String, dynamic> json) {
    return DomicilioModel(
      id: json['id']?.toString() ?? '',
      pedidoId: json['pedidoId']?.toString() ?? json['pedido']?.toString() ?? '',
      clienteNombre: json['clienteNombre'] ?? json['cliente']?['nombre'] ?? '',
      direccion: json['direccion'] ?? json['address'] ?? '',
      ciudad: json['ciudad'] ?? json['city'] ?? '',
      repartidorId: json['repartidorId']?.toString(),
      repartidorNombre: json['repartidorNombre'] ?? json['repartidor']?['nombre'],
      estado: _parseEstado(json['estado'] ?? 'pendiente'),
      fechaAsignacion: json['fechaAsignacion'] != null
          ? DateTime.parse(json['fechaAsignacion'])
          : json['assignedAt'] != null
              ? DateTime.parse(json['assignedAt'])
              : null,
      fechaEntrega: json['fechaEntrega'] != null
          ? DateTime.parse(json['fechaEntrega'])
          : json['deliveredAt'] != null
              ? DateTime.parse(json['deliveredAt'])
              : null,
      observaciones: json['observaciones'] ?? json['notes'],
    );
  }

  static EstadoDomicilio _parseEstado(String value) {
    final normalized = value.toLowerCase();
    for (final estado in EstadoDomicilio.values) {
      if (estado.name == normalized) return estado;
    }
    if (normalized.contains('pendiente')) return EstadoDomicilio.pendiente;
    if (normalized.contains('camino')) return EstadoDomicilio.enCamino;
    if (normalized.contains('entregado')) return EstadoDomicilio.entregado;
    if (normalized.contains('fallido') || normalized.contains('cancelado')) return EstadoDomicilio.fallido;
    return EstadoDomicilio.pendiente;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pedidoId': pedidoId,
      'clienteNombre': clienteNombre,
      'direccion': direccion,
      'ciudad': ciudad,
      'repartidorId': repartidorId,
      'repartidorNombre': repartidorNombre,
      'estado': estado.name,
      'fechaAsignacion': fechaAsignacion?.toIso8601String(),
      'fechaEntrega': fechaEntrega?.toIso8601String(),
      'observaciones': observaciones,
    };
  }
}
