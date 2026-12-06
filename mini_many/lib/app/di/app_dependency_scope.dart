import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/features/catalog/data/data_sources/mock_catalog_data_source.dart';
import 'package:mini_many/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:mini_many/features/catalog/domain/repositories/catalog_repository.dart';

/// The application composition root.
///
/// Concrete data sources are registered here, so they can be replaced without
/// changing domain or presentation code.
class AppDependencyScope extends StatelessWidget {
  const AppDependencyScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CatalogRepository>(
          create: (_) =>
              const CatalogRepositoryImpl(dataSource: MockCatalogDataSource()),
        ),
      ],
      child: child,
    );
  }
}
