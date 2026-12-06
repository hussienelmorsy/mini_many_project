import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_many/app/app.dart';
import 'package:mini_many/features/splash/presentation/screens/splash_screen.dart';
import 'package:mini_many/generated/l10n.dart';

void main() {
  test('supports English and Arabic localizations', () async {
    expect(S.delegate.isSupported(const Locale('en')), isTrue);
    expect(S.delegate.isSupported(const Locale('ar')), isTrue);

    await S.load(const Locale('ar'));

    expect(S.current.getStarted, 'ابدأ الآن');
  });

  testWidgets('app starts on the splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
