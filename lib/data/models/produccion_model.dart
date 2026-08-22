import 'package:movilsurtitela/domain/entities/produccion.dart';

class ProcesoProduccionModel extends ProcesoProduccion {
  ProcesoProduccionModel({
    required super.id,
    required super.pedidoId,
    required super.etapa,
    required super.estado,
    super.tallerExterno,
    super.fechaInicio,
    super.fechaFin,
    required super.responsable,
  });

  factory ProcesoProduccionModel.fromJson(Map<String, dynamic> json) {
    return ProcesoProduccionModel(
      id: json['id']?.toString() ?? json['ref']?.toString() ?? '',
      pedidoId: json['pedidoId']?.toString() ?? json['orderId']?.toString() ?? '',
      etapa: _parseEtapa(json['etapa'] ?? json['stage'] ?? 'corte'),
      estado: _parseEstado(json['estado'] ?? json['status'] ?? 'pendiente'),
      tallerExterno: json['tallerExterno'] ?? json['workshop']?['nombre'],
      fechaInicio: json['fechaInicio'] != null
          ? DateTime.parse(json['fechaInicio'])
          : json['startDate'] != null
              ? DateTime.parse(json['startDate'])
              : null,
      fechaFin: json['fechaFin'] != null
          ? DateTime.parse(json['fechaFin'])
          : json['endDate'] != null
              ? DateTime.parse(json['endDate'])
              : null,
      responsable: json['responsable'] ?? json['assignedTo']?['nombre'] ?? '',
    );
  }

  static EtapaProduccion _parseEtapa(String value) {
    final normalized = value.toLowerCase();
    if (normalized.contains('corte')) return EtapaProduccion.corte;
    if (normalized.contains('confeccion')) return EtapaProduccion.confeccion;
    if (normalized.contains('estampado')) return EtapaProduccion.estampado;
    return EtapaProduccion.corte;
  }

  static EstadoProceso _parseEstado(String value) {
    final normalized = value.toLowerCase();
    if (normalized.contains('pendiente')) return EstadoProceso.pendiente;
    if (normalized.contains('proceso') || normalized.contains('en_proceso')) return EstadoProceso.enProceso;
    if (normalized.contains('terminado') || normalized.contains('completado')) return EstadoProceso.completado;
    return EstadoProceso.pendiente;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pedidoId': pedidoId,
      'etapa': etapa.name,
      'estado': estado.name,
      'tallerExterno': tallerExterno,
      'fechaInicio': fechaInicio?.toIso8601String(),
      'fechaFin': fechaFin?.toIso8601String(),
      'responsable': responsable,
    };
  }
}
