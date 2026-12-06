import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_many/core/theme/app_theme.dart';
import 'package:mini_many/features/catalog/data/data_sources/mock_catalog_data_source.dart';
import 'package:mini_many/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:mini_many/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:mini_many/features/home/presentation/screens/home_screen.dart';
import 'package:mini_many/generated/l10n.dart';

void main() {
  final configurations = [
    (
      size: const Size(390, 844),
      locale: const Locale('en'),
      greeting: 'Made for memorable gatherings',
    ),
    (
      size: const Size(390, 844),
      locale: const Locale('ar'),
      greeting: 'صُممت لضيافة لا تُنسى',
    ),
    (
      size: const Size(1280, 900),
      locale: const Locale('en'),
      greeting: 'Made for memorable gatherings',
    ),
  ];

  for (final configuration in configurations) {
    testWidgets(
      'home adapts at ${configuration.size} in ${configuration.locale.languageCode}',
      (tester) async {
        tester.view.physicalSize = configuration.size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          RepositoryProvider<CatalogRepository>(
            create: (_) => const CatalogRepositoryImpl(
              dataSource: MockCatalogDataSource(),
            ),
            child: MaterialApp(
              locale: configuration.locale,
              theme: AppTheme.lightTheme,
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: S.delegate.supportedLocales,
              home: const HomeScreen(),
            ),
          ),
        );

        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 700));

        expect(find.text(configuration.greeting), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
}
