import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lootree/core/di/injection.dart';

// Global BLoCs
import 'package:lootree/presentation/blocs/app_sync/app_sync_bloc.dart';

// Catalog List
import 'package:lootree/presentation/blocs/catalog/catalog_list/catalog_list_bloc.dart';
import 'package:lootree/presentation/screens/catalog/catalog_screen.dart';

// Catalog Composition
import '../../presentation/blocs/catalog/catalog_composition_list/catalog_composition_list_bloc.dart';
import '../../presentation/screens/catalog/catalog_composition_screen.dart';

// Catalog Detail
import '../../presentation/blocs/catalog/catalog_item_detail/catalog_item_detail_bloc.dart';
import '../../presentation/screens/catalog/catalog_item_detail_screen.dart';

// Catalog Form
import '../../presentation/blocs/catalog/catalog_item_form/catalog_item_form_bloc.dart';
import '../../presentation/screens/catalog/catalog_item_form_screen.dart';
import '../../domain/entities/catalog_item.dart';

// General Screens
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/main/main_scaffold.dart';

/// Global router configuration using go_router.
GoRouter createAppRouter(AppDependencies dependencies) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/catalog-composition/:id',
        builder: (context, state) {
          final itemId = int.parse(state.pathParameters['id']!);
          final asParent = state.uri.queryParameters['asParent'] == 'true';
          final title = state.uri.queryParameters['title'] ?? 'Relationships';

          return BlocProvider<CatalogCompositionListBloc>(
            create: (context) => CatalogCompositionListBloc(
              dependencies.getCatalogCompositionsUseCase,
              itemId: itemId,
              asParent: asParent,
            ),
            child: CatalogCompositionScreen(title: title),
          );
        },
      ),

      GoRoute(
        path: '/catalog-detail/:id',
        builder: (context, state) {
          final itemId = int.parse(state.pathParameters['id']!);

          return BlocProvider<CatalogItemDetailBloc>(
            create: (context) => CatalogItemDetailBloc(
              dependencies.getCatalogItemByIdUseCase,
              dependencies.getCatalogCompositionsUseCase,
              dependencies.deleteCatalogItemsUseCase,
              context.read<AppSyncBloc>(),
            ),
            child: CatalogItemDetailScreen(itemId: itemId),
          );
        },
      ),

      GoRoute(
        path: '/catalog-form',
        builder: (context, state) {
          final itemToEdit = state.extra as CatalogItem?;

          return BlocProvider<CatalogItemFormBloc>(
            create: (context) => CatalogItemFormBloc(
              dependencies.getSearchBlueprintsUseCase,
              dependencies.createCatalogItemUseCase,
              dependencies.updateCatalogItemUseCase,
              dependencies.getExternalItemDetailsUseCase,
            ),
            child: CatalogItemFormScreen(item: itemToEdit),
          );
        },
      ),

      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(
            path: '/collection',
            builder: (context, state) =>
                const Center(child: Text('Collection')),
          ),
          GoRoute(
            path: '/inventory',
            builder: (context, state) => const Center(child: Text('Inventory')),
          ),
          GoRoute(
            path: '/catalog',
            builder: (context, state) {
              return BlocProvider<CatalogListBloc>(
                create: (context) => CatalogListBloc(
                  dependencies.getCatalogItemsUseCase,
                  dependencies.getCatalogItemByIdUseCase,
                  dependencies.refreshCatalogItemsUseCase,
                  context.read<AppSyncBloc>(),
                ),
                child: const CatalogScreen(),
              );
            },
          ),
        ],
      ),
    ],
  );
}
