import 'package:movilsurtitela/domain/entities/producto.dart';

class ProductoModel extends Producto {
  ProductoModel({
    required super.id,
    required super.nombre,
    required super.categoria,
    required super.descripcion,
    required super.imagen,
    required super.tallas,
    required super.colores,
    required super.precioBase,
    required super.stock,
    required super.stockPorTalla,
    required super.estado,
  });

  factory ProductoModel.fromJson(Map<String, dynamic> json) {
    return ProductoModel(
      id: json['id']?.toString() ?? json['ref']?.toString() ?? '',
      nombre: json['nombre'] ?? '',
      categoria: _parseCategoria(json['categoria'] ?? json['categoriaId'] ?? ''),
      descripcion: json['descripcion'] ?? json['descripcionCorta'] ?? '',
      imagen: json['imagenPrincipal'] ?? json['imagen'] ?? '',
      tallas: List<String>.from(json['tallas'] ?? []),
      colores: List<String>.from(json['colores'] ?? []),
      precioBase: (json['precio'] ?? json['precioBase'] ?? 0).toDouble(),
      stock: json['cantidadStock'] ?? json['stock'] ?? 0,
      stockPorTalla: Map<String, int>.from(json['stockPorTalla'] ?? {}),
      estado: _parseEstado(json['estado'] ?? json['stockStatus'] ?? 'Activo'),
    );
  }

  static CategoriaProducto _parseCategoria(String value) {
    final normalized = value.toLowerCase();
    if (normalized.contains('camiseta')) return CategoriaProducto.camiseta;
    if (normalized.contains('buso') || normalized.contains('hoodie')) return CategoriaProducto.buso;
    if (normalized.contains('pantalon')) return CategoriaProducto.pantaloneta;
    if (normalized.contains('gorra')) return CategoriaProducto.gorra;
    return CategoriaProducto.otro;
  }

  static EstadoProducto _parseEstado(String value) {
    final normalized = value.toLowerCase();
    if (normalized.contains('activo') || normalized.contains('ok') || normalized.contains('disponible')) {
      return EstadoProducto.disponible;
    }
    if (normalized.contains('agotado') || normalized.contains('bajo')) {
      return EstadoProducto.agotado;
    }
    return EstadoProducto.descontinuado;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'categoria': categoria.name,
      'descripcion': descripcion,
      'imagen': imagen,
      'tallas': tallas,
      'colores': colores,
      'precioBase': precioBase,
      'stock': stock,
      'stockPorTalla': stockPorTalla,
      'estado': estado.name,
    };
  }

  factory ProductoModel.fromEntity(Producto producto) {
    return ProductoModel(
      id: producto.id,
      nombre: producto.nombre,
      categoria: producto.categoria,
      descripcion: producto.descripcion,
      imagen: producto.imagen,
      tallas: producto.tallas,
      colores: producto.colores,
      precioBase: producto.precioBase,
      stock: producto.stock,
      stockPorTalla: producto.stockPorTalla,
      estado: producto.estado,
    );
  }
}
