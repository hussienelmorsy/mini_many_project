import '../entities/catalog_snapshot.dart';

abstract interface class CatalogRepository {
  Future<CatalogSnapshot> getCatalog();
}
