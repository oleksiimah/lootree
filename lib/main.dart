import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'package:isar_community/isar.dart';
import 'package:lootree/data/models/local/catalog_composition_model.dart';
import 'package:lootree/data/models/local/catalog_item_model.dart';
import 'package:lootree/data/models/local/collection_node_model.dart';
import 'package:lootree/data/models/local/inventory_item_model.dart';
import 'package:lootree/data/repositories/isar_catalog_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //Isar Database
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open([
    CatalogCompositionModelSchema,
    CatalogItemModelSchema,
    CollectionNodeModelSchema,
    InventoryItemModelSchema,
  ], directory: dir.path);

  final catalogRepo = IsarCatalogRepository(isar);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
