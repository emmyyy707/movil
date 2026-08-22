abstract class ProductionRepository {
  Future<List<dynamic>> getProductionOrders({Map<String, dynamic>? filters});
  Future<dynamic> createProductionOrder(Map<String, dynamic> data);
  Future<dynamic> updateProgress(String id, Map<String, dynamic> data);
  Future<dynamic> completeProduction(String id);
  Future<List<dynamic>> getWorkshops();
  Future<dynamic> createWorkshop(Map<String, dynamic> data);
}
