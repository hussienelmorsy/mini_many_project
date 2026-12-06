import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/entities/product_category.dart';
import '../../domain/usecases/get_catalog.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc({required GetCatalog getCatalog})
    : _getCatalog = getCatalog,
      super(const CatalogState()) {
    on<CatalogRequested>(_onRequested);
    on<CatalogCategorySelected>(_onCategorySelected);
    on<CatalogSearchChanged>(_onSearchChanged);
    on<CatalogFavoriteToggled>(_onFavoriteToggled);
  }

  final GetCatalog _getCatalog;

  Future<void> _onRequested(
    CatalogRequested event,
    Emitter<CatalogState> emit,
  ) async {
    emit(state.copyWith(status: CatalogStatus.loading, clearError: true));
    try {
      final catalog = await _getCatalog();
      emit(
        state.copyWith(
          status: CatalogStatus.success,
          categories: catalog.categories,
          products: catalog.products,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CatalogStatus.failure,
          errorMessage: 'catalog_load_failed',
        ),
      );
    }
  }

  void _onCategorySelected(
    CatalogCategorySelected event,
    Emitter<CatalogState> emit,
  ) {
    emit(
      state.copyWith(
        selectedCategoryId: event.categoryId,
        clearSelectedCategory: event.categoryId == null,
      ),
    );
  }

  void _onSearchChanged(
    CatalogSearchChanged event,
    Emitter<CatalogState> emit,
  ) {
    emit(state.copyWith(searchQuery: event.query.trim()));
  }

  void _onFavoriteToggled(
    CatalogFavoriteToggled event,
    Emitter<CatalogState> emit,
  ) {
    final favorites = Set<String>.of(state.favoriteProductIds);
    favorites.contains(event.productId)
        ? favorites.remove(event.productId)
        : favorites.add(event.productId);
    emit(state.copyWith(favoriteProductIds: favorites));
  }
}
