import 'package:movilsurtitela/domain/entities/abono.dart';

class AbonoModel extends Abono {
  AbonoModel({
    required super.id,
    required super.pedidoId,
    required super.clienteNombre,
    required super.monto,
    required super.metodoPago,
    super.comprobante,
    required super.fecha,
    required super.registradoPor,
  });

  factory AbonoModel.fromJson(Map<String, dynamic> json) {
    return AbonoModel(
      id: json['id']?.toString() ?? '',
      pedidoId: json['pedidoId']?.toString() ?? json['orderId']?.toString() ?? '',
      clienteNombre: json['clienteNombre'] ?? json['cliente']?['nombre'] ?? '',
      monto: (json['monto'] ?? json['amount'] ?? 0).toDouble(),
      metodoPago: _parseMetodo(json['metodoPago'] ?? json['paymentMethod'] ?? 'efectivo'),
      comprobante: json['comprobante'] ?? json['receipt'],
      fecha: json['fecha'] != null
          ? DateTime.parse(json['fecha'])
          : json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime.now(),
      registradoPor: json['registradoPor'] ?? json['registeredBy'] ?? '',
    );
  }

  static MetodoPago _parseMetodo(String value) {
    final normalized = value.toLowerCase();
    if (normalized.contains('efectivo')) return MetodoPago.efectivo;
    if (normalized.contains('transferencia')) return MetodoPago.transferencia;
    if (normalized.contains('tarjeta')) return MetodoPago.tarjeta;
    return MetodoPago.efectivo;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pedidoId': pedidoId,
      'clienteNombre': clienteNombre,
      'monto': monto,
      'metodoPago': metodoPago.name,
      'comprobante': comprobante,
      'fecha': fecha.toIso8601String(),
      'registradoPor': registradoPor,
    };
  }
}
