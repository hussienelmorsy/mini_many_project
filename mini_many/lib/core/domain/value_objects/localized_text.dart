import 'package:equatable/equatable.dart';

/// A language-independent value object used by domain entities.
class LocalizedText extends Equatable {
  const LocalizedText({required this.ar, required this.en});

  final String ar;
  final String en;

  String resolve(String languageCode) => languageCode == 'ar' ? ar : en;

  @override
  List<Object> get props => [ar, en];
}
