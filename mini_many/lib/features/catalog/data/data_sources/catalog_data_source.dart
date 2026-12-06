/// Contract implemented by remote, local, or mock catalog providers.
abstract interface class CatalogDataSource {
  Future<Map<String, Object?>> fetchCatalog();
}
