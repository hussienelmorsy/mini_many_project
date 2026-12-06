import 'package:flutter_test/flutter_test.dart';
import 'package:mini_many/core/domain/value_objects/localized_text.dart';
import 'package:mini_many/features/catalog/domain/entities/catalog_snapshot.dart';
import 'package:mini_many/features/catalog/domain/entities/product.dart';
import 'package:mini_many/features/catalog/domain/entities/product_category.dart';
import 'package:mini_many/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:mini_many/features/catalog/domain/usecases/get_catalog.dart';
import 'package:mini_many/features/catalog/presentation/bloc/catalog_bloc.dart';

void main() {
  const category = ProductCategory(
    id: 'vine-leaves',
    name: LocalizedText(ar: 'ورق عنب', en: 'Vine leaves'),
    artworkKey: 'leaves',
  );
  const product = Product(
    id: 'mix-roll',
    categoryId: 'vine-leaves',
    name: LocalizedText(ar: 'ميكس رول', en: 'Mix Roll'),
    description: LocalizedText(ar: 'وصف عربي', en: 'English description'),
    price: 24,
    artworkKey: 'leaves',
    isFeatured: true,
  );

  test('loads, filters, and favorites catalog products', () async {
    final bloc = CatalogBloc(
      getCatalog: GetCatalog(
        _FakeCatalogRepository(
          snapshot: const CatalogSnapshot(
            categories: [category],
            products: [product],
          ),
        ),
      ),
    );
    addTearDown(bloc.close);

    final loadedState = bloc.stream.firstWhere(
      (state) => state.status == CatalogStatus.success,
    );
    bloc.add(const CatalogRequested());
    expect((await loadedState).featuredProducts, [product]);

    final filteredState = bloc.stream.firstWhere(
      (state) => state.searchQuery == 'mix',
    );
    bloc.add(const CatalogSearchChanged('mix'));
    expect((await filteredState).filteredProducts('en'), [product]);

    final favoriteState = bloc.stream.firstWhere(
      (state) => state.favoriteProductIds.contains(product.id),
    );
    bloc.add(CatalogFavoriteToggled(product.id));
    expect((await favoriteState).favoriteProductIds, contains(product.id));
  });
}

class _FakeCatalogRepository implements CatalogRepository {
  const _FakeCatalogRepository({required this.snapshot});

  final CatalogSnapshot snapshot;

  @override
  Future<CatalogSnapshot> getCatalog() async => snapshot;
}
