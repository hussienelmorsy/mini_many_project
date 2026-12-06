part of 'cart_bloc.dart';

class CartState extends Equatable {
  const CartState({this.lines = const []});

  final List<CartLine> lines;

  int get totalQuantity =>
      lines.fold(0, (total, line) => total + line.quantity);

  double get subtotal => lines.fold(0, (total, line) => total + line.subtotal);

  bool get isEmpty => lines.isEmpty;

  CartLine? lineFor(String productId) {
    for (final line in lines) {
      if (line.product.id == productId) return line;
    }
    return null;
  }

  CartState copyWith({List<CartLine>? lines}) {
    return CartState(lines: lines ?? this.lines);
  }

  @override
  List<Object> get props => [lines];
}
