abstract class StockRepository {
  Future<List<dynamic>> getSuppliers();
  Future<List<dynamic>> getRawMaterials();
  Future<List<dynamic>> getMovements({Map<String, dynamic>? filters});
  Future<List<dynamic>> getStockAlerts();
  Future<dynamic> createSupplier(Map<String, dynamic> data);
  Future<dynamic> createRawMaterial(Map<String, dynamic> data);
  Future<dynamic> registerMovement(Map<String, dynamic> data);
}
