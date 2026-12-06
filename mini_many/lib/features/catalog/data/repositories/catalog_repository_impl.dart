import '../../domain/entities/catalog_snapshot.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../data_sources/catalog_data_source.dart';
import '../models/product_category_model.dart';
import '../models/product_model.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl({required CatalogDataSource dataSource})
    : _dataSource = dataSource;

  final CatalogDataSource _dataSource;

  @override
  Future<CatalogSnapshot> getCatalog() async {
    final payload = await _dataSource.fetchCatalog();
    final categoriesJson = payload['categories']! as List<Object?>;
    final productsJson = payload['products']! as List<Object?>;

    return CatalogSnapshot(
      categories: categoriesJson
          .map(
            (item) => ProductCategoryModel.fromJson(
              item! as Map<String, Object?>,
            ).toEntity(),
          )
          .toList(growable: false),
      products: productsJson
          .map(
            (item) =>
                ProductModel.fromJson(item! as Map<String, Object?>).toEntity(),
          )
          .toList(growable: false),
    );
  }
}
