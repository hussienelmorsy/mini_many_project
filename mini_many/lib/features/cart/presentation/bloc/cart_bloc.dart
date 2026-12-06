import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/features/catalog/domain/entities/product.dart';

import '../../domain/entities/cart_line.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<CartProductAdded>(_onProductAdded);
    on<CartProductIncremented>(_onProductIncremented);
    on<CartProductDecremented>(_onProductDecremented);
    on<CartProductRemoved>(_onProductRemoved);
    on<CartCleared>((event, emit) => emit(const CartState()));
  }

  void _onProductAdded(CartProductAdded event, Emitter<CartState> emit) {
    final existingLine = state.lineFor(event.product.id);
    if (existingLine == null) {
      emit(
        state.copyWith(
          lines: [
            ...state.lines,
            CartLine(product: event.product, quantity: 1),
          ],
        ),
      );
      return;
    }
    _updateQuantity(existingLine, existingLine.quantity + 1, emit);
  }

  void _onProductIncremented(
    CartProductIncremented event,
    Emitter<CartState> emit,
  ) {
    final line = state.lineFor(event.productId);
    if (line != null) {
      _updateQuantity(line, line.quantity + 1, emit);
    }
  }

  void _onProductDecremented(
    CartProductDecremented event,
    Emitter<CartState> emit,
  ) {
    final line = state.lineFor(event.productId);
    if (line == null) return;
    if (line.quantity == 1) {
      emit(
        state.copyWith(
          lines: state.lines
              .where((item) => item.product.id != event.productId)
              .toList(growable: false),
        ),
      );
      return;
    }
    _updateQuantity(line, line.quantity - 1, emit);
  }

  void _onProductRemoved(CartProductRemoved event, Emitter<CartState> emit) {
    emit(
      state.copyWith(
        lines: state.lines
            .where((item) => item.product.id != event.productId)
            .toList(growable: false),
      ),
    );
  }

  void _updateQuantity(CartLine target, int quantity, Emitter<CartState> emit) {
    emit(
      state.copyWith(
        lines: state.lines
            .map(
              (line) => line.product.id == target.product.id
                  ? line.copyWith(quantity: quantity)
                  : line,
            )
            .toList(growable: false),
      ),
    );
  }
}
