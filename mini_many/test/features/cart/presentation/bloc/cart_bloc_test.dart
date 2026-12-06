import 'package:flutter_test/flutter_test.dart';
import 'package:mini_many/core/domain/value_objects/localized_text.dart';
import 'package:mini_many/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:mini_many/features/catalog/domain/entities/product.dart';

void main() {
  const product = Product(
    id: 'product-1',
    categoryId: 'category-1',
    name: LocalizedText(ar: 'منتج', en: 'Product'),
    description: LocalizedText(ar: 'وصف', en: 'Description'),
    price: 12.5,
    artworkKey: 'tray',
  );

  test(
    'adds, increments, and removes products while calculating totals',
    () async {
      final bloc = CartBloc();
      addTearDown(bloc.close);

      final addedState = bloc.stream.firstWhere(
        (state) => state.totalQuantity == 1,
      );
      bloc.add(const CartProductAdded(product));
      expect((await addedState).subtotal, 12.5);

      final incrementedState = bloc.stream.firstWhere(
        (state) => state.totalQuantity == 2,
      );
      bloc.add(CartProductIncremented(product.id));
      expect((await incrementedState).subtotal, 25);

      final decrementedState = bloc.stream.firstWhere(
        (state) => state.totalQuantity == 1,
      );
      bloc.add(CartProductDecremented(product.id));
      expect((await decrementedState).subtotal, 12.5);

      final emptyState = bloc.stream.firstWhere((state) => state.isEmpty);
      bloc.add(CartProductDecremented(product.id));
      expect((await emptyState).lines, isEmpty);
    },
  );
}
