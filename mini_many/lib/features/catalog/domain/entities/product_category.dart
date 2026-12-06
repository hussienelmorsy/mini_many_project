import 'package:equatable/equatable.dart';
import 'package:mini_many/core/domain/value_objects/localized_text.dart';

class ProductCategory extends Equatable {
  const ProductCategory({
    required this.id,
    required this.name,
    required this.artworkKey,
  });

  final String id;
  final LocalizedText name;
  final String artworkKey;

  @override
  List<Object> get props => [id, name, artworkKey];
}
