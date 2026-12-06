import '../entities/catalog_snapshot.dart';
import '../repositories/catalog_repository.dart';

class GetCatalog {
  const GetCatalog(this._repository);

  final CatalogRepository _repository;

  Future<CatalogSnapshot> call() => _repository.getCatalog();
}
