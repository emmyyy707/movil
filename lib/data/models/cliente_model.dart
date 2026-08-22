import 'package:movilsurtitela/domain/entities/cliente.dart';

class ClienteModel extends Cliente {
  ClienteModel({
    required super.id,
    required super.nombre,
    required super.telefono,
    super.email,
    required super.direccion,
    required super.ciudad,
    required super.tipoCliente,
    required super.totalCompras,
    required super.pedidosRealizados,
    required super.fechaRegistro,
  });

  factory ClienteModel.fromJson(Map<String, dynamic> json) {
    return ClienteModel(
      id: json['id']?.toString() ?? '',
      nombre: json['nombre'] ?? '',
      telefono: json['telefono'] ?? json['tel'] ?? '',
      email: json['email'],
      direccion: json['direccion'] ?? json['address'] ?? '',
      ciudad: json['ciudad'] ?? json['city'] ?? '',
      tipoCliente: json['tipoCliente'] == 'mayorista'
          ? TipoCliente.mayorista
          : TipoCliente.minorista,
      totalCompras: (json['totalCompras'] ?? json['total_compras'] ?? 0).toDouble(),
      pedidosRealizados: json['pedidosRealizados'] ?? json['pedidos_realizados'] ?? 0,
      fechaRegistro: json['fechaRegistro'] != null
          ? DateTime.parse(json['fechaRegistro'])
          : json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'telefono': telefono,
      'email': email,
      'direccion': direccion,
      'ciudad': ciudad,
      'tipoCliente': tipoCliente.name,
      'totalCompras': totalCompras,
      'pedidosRealizados': pedidosRealizados,
      'fechaRegistro': fechaRegistro.toIso8601String(),
    };
  }
}
