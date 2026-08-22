import 'package:movilsurtitela/domain/entities/producto.dart';
import 'package:movilsurtitela/domain/repositories/catalog_repository.dart';

class GetCatalog {
  final CatalogRepository catalogRepository;

  GetCatalog(this.catalogRepository);

  Future<List<Producto>> call({Map<String, dynamic>? filters}) async {
    return await catalogRepository.getProducts(filters: filters);
  }
}
