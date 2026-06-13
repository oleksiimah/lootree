import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lootree/core/di/injection.dart';

// Global BLoCs
import 'package:lootree/presentation/blocs/app_sync/app_sync_bloc.dart';

// Catalog
import 'package:lootree/presentation/blocs/catalog/catalog_list/catalog_list_bloc.dart';
import 'package:lootree/presentation/screens/catalog/catalog_screen.dart';
import '../../presentation/blocs/catalog/catalog_composition_list/catalog_composition_list_bloc.dart';
import '../../presentation/screens/catalog/catalog_composition_screen.dart';
import '../../presentation/blocs/catalog/catalog_item_detail/catalog_item_detail_bloc.dart';
import '../../presentation/screens/catalog/catalog_item_detail_screen.dart';
import '../../presentation/blocs/catalog/catalog_item_form/catalog_item_form_bloc.dart';
import '../../presentation/screens/catalog/catalog_item_form_screen.dart';
import '../../domain/entities/catalog_item.dart';

// Inventory
import '../../domain/repositories/inventory_repository.dart';
import '../../presentation/blocs/inventory/inventory_list/inventory_list_bloc.dart';
import '../../presentation/blocs/inventory/inventory_list/inventory_list_event.dart';
import '../../presentation/screens/inventory/inventory_screen.dart';
import '../../presentation/blocs/inventory/inventory_item_form/inventory_item_form_bloc.dart';
import '../../presentation/screens/inventory/inventory_item_form_screen.dart';
import '../../presentation/blocs/inventory/inventory_item_detail/inventory_item_detail_bloc.dart';
import '../../presentation/screens/inventory/inventory_item_detail_screen.dart';
import '../../presentation/blocs/inventory/inventory_composition_list/inventory_composition_list_bloc.dart';
import '../../presentation/screens/inventory/inventory_composition_screen.dart';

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

      // ==========================================
      // CATALOG ROUTES
      // ==========================================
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

      // ==========================================
      // INVENTORY ROUTES
      // ==========================================
      GoRoute(
        path: '/inventory-nested',
        builder: (context, state) {
          final parentId = state.uri.queryParameters['parentId'] != null
              ? int.tryParse(state.uri.queryParameters['parentId']!)
              : null;
          final collectionId = state.uri.queryParameters['collectionId'] != null
              ? int.tryParse(state.uri.queryParameters['collectionId']!)
              : null;
          final catalogId = state.uri.queryParameters['catalogId'] != null
              ? int.tryParse(state.uri.queryParameters['catalogId']!)
              : null;
          final title =
              state.uri.queryParameters['title'] ?? 'Inventory Details';

          return BlocProvider<InventoryListBloc>(
            create: (context) {
              final bloc = InventoryListBloc(
                dependencies.getInventoryItemsUseCase,
                dependencies.getInventoryItemByIdUseCase,
                dependencies.refreshInventoryCatalogDataUseCase,
                context.read<AppSyncBloc>(),
              );

              // Seed the bloc with the context-specific filter before fetching
              bloc.add(
                InventoryListFilterChanged(
                  filter: InventoryFilter(
                    parentId: parentId,
                    collectionId: collectionId,
                    catalogId: catalogId,
                  ),
                ),
              );

              return bloc;
            },
            child: InventoryScreen(isNestedView: true, title: title),
          );
        },
      ),

      GoRoute(
        path: '/inventory-form',
        builder: (context, state) {
          final inventoryId = state.uri.queryParameters['inventoryId'] != null
              ? int.tryParse(state.uri.queryParameters['inventoryId']!)
              : null;
          final catalogId = state.uri.queryParameters['catalogId'] != null
              ? int.tryParse(state.uri.queryParameters['catalogId']!)
              : null;
          final collectionId = state.uri.queryParameters['collectionId'] != null
              ? int.tryParse(state.uri.queryParameters['collectionId']!)
              : null;
          final parentId = state.uri.queryParameters['parentId'] != null
              ? int.tryParse(state.uri.queryParameters['parentId']!)
              : null;

          return BlocProvider<InventoryItemFormBloc>(
            create: (context) => InventoryItemFormBloc(
              dependencies.getInventoryItemByIdUseCase,
              dependencies.getCatalogItemByIdUseCase,
              dependencies.createInventoryItemUseCase,
              dependencies.updateInventoryItemUseCase,
            ),
            child: InventoryItemFormScreen(
              inventoryId: inventoryId,
              catalogId: catalogId,
              collectionId: collectionId,
              parentId: parentId,
            ),
          );
        },
      ),

      GoRoute(
        path: '/inventory-detail/:id',
        builder: (context, state) {
          final itemId = int.parse(state.pathParameters['id']!);

          return BlocProvider<InventoryItemDetailBloc>(
            create: (context) => InventoryItemDetailBloc(
              dependencies.getInventoryItemByIdUseCase,
              dependencies.getCatalogItemByIdUseCase,
              dependencies.getCatalogCompositionsUseCase,
              dependencies.getInventoryItemsUseCase,
              dependencies.deleteInventoryItemsUseCase,
              dependencies.detailInventoryItemUseCase,
            ),
            child: InventoryItemDetailScreen(itemId: itemId),
          );
        },
      ),

      GoRoute(
        path: '/inventory-composition/:parentId',
        builder: (context, state) {
          final parentId = int.parse(state.pathParameters['parentId']!);
          final title =
              state.uri.queryParameters['title'] ?? 'Container Contents';

          return BlocProvider<InventoryCompositionListBloc>(
            create: (context) => InventoryCompositionListBloc(
              dependencies.getInventoryItemByIdUseCase,
              dependencies.getCatalogItemByIdUseCase,
              dependencies.getCatalogCompositionsUseCase,
              dependencies.getInventoryItemsUseCase,
              dependencies.detailInventoryItemUseCase,
              dependencies.updateInventoryItemUseCase, // <- ДОДАНО ТУТ
            ),
            child: InventoryCompositionScreen(parentId: parentId, title: title),
          );
        },
      ),

      // ==========================================
      // MAIN SHELL (BOTTOM NAVIGATION)
      // ==========================================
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
            builder: (context, state) {
              return BlocProvider<InventoryListBloc>(
                create: (context) => InventoryListBloc(
                  dependencies.getInventoryItemsUseCase,
                  dependencies.getInventoryItemByIdUseCase,
                  dependencies.refreshInventoryCatalogDataUseCase,
                  context.read<AppSyncBloc>(),
                ),
                child: const InventoryScreen(isNestedView: false),
              );
            },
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
