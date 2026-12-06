part of 'catalog_bloc.dart';

sealed class CatalogEvent extends Equatable {
  const CatalogEvent();

  @override
  List<Object?> get props => [];
}

final class CatalogRequested extends CatalogEvent {
  const CatalogRequested();
}

final class CatalogCategorySelected extends CatalogEvent {
  const CatalogCategorySelected(this.categoryId);

  final String? categoryId;

  @override
  List<Object?> get props => [categoryId];
}

final class CatalogSearchChanged extends CatalogEvent {
  const CatalogSearchChanged(this.query);

  final String query;

  @override
  List<Object> get props => [query];
}

final class CatalogFavoriteToggled extends CatalogEvent {
  const CatalogFavoriteToggled(this.productId);

  final String productId;

  @override
  List<Object> get props => [productId];
}
