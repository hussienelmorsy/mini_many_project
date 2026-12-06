part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

final class CartProductAdded extends CartEvent {
  const CartProductAdded(this.product);

  final Product product;

  @override
  List<Object> get props => [product];
}

final class CartProductIncremented extends CartEvent {
  const CartProductIncremented(this.productId);

  final String productId;

  @override
  List<Object> get props => [productId];
}

final class CartProductDecremented extends CartEvent {
  const CartProductDecremented(this.productId);

  final String productId;

  @override
  List<Object> get props => [productId];
}

final class CartProductRemoved extends CartEvent {
  const CartProductRemoved(this.productId);

  final String productId;

  @override
  List<Object> get props => [productId];
}

final class CartCleared extends CartEvent {
  const CartCleared();
}
