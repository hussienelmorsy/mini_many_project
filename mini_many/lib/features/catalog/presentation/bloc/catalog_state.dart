part of 'catalog_bloc.dart';

enum CatalogStatus { initial, loading, success, failure }

class CatalogState extends Equatable {
  const CatalogState({
    this.status = CatalogStatus.initial,
    this.categories = const [],
    this.products = const [],
    this.favoriteProductIds = const {},
    this.searchQuery = '',
    this.selectedCategoryId,
    this.errorMessage,
  });

  final CatalogStatus status;
  final List<ProductCategory> categories;
  final List<Product> products;
  final Set<String> favoriteProductIds;
  final String searchQuery;
  final String? selectedCategoryId;
  final String? errorMessage;

  List<Product> get featuredProducts =>
      products.where((product) => product.isFeatured).toList(growable: false);

  List<Product> filteredProducts(String languageCode) {
    final normalizedQuery = searchQuery.toLowerCase();
    return products
        .where((product) {
          final matchesCategory =
              selectedCategoryId == null ||
              product.categoryId == selectedCategoryId;
          final searchableText =
              '${product.name.resolve(languageCode)} '
                      '${product.description.resolve(languageCode)}'
                  .toLowerCase();
          final matchesSearch =
              normalizedQuery.isEmpty ||
              searchableText.contains(normalizedQuery);
          return matchesCategory && matchesSearch;
        })
        .toList(growable: false);
  }

  CatalogState copyWith({
    CatalogStatus? status,
    List<ProductCategory>? categories,
    List<Product>? products,
    Set<String>? favoriteProductIds,
    String? searchQuery,
    String? selectedCategoryId,
    String? errorMessage,
    bool clearSelectedCategory = false,
    bool clearError = false,
  }) {
    return CatalogState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      products: products ?? this.products,
      favoriteProductIds: favoriteProductIds ?? this.favoriteProductIds,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategoryId: clearSelectedCategory
          ? null
          : selectedCategoryId ?? this.selectedCategoryId,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    categories,
    products,
    favoriteProductIds,
    searchQuery,
    selectedCategoryId,
    errorMessage,
  ];
}
