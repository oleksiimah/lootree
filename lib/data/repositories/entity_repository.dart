import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/entity_node.dart';

class EntityRepository {
  late Future<Isar> db;

  EntityRepository() {
    db = _initDb();
  }

  Future<Isar> _initDb() async {
    if (Isar.instanceNames.isEmpty) {
      final dir = await getApplicationDocumentsDirectory();
      return await Isar.open(
        [EntityNodeSchema],
        directory: dir.path,
      );
    }
    return Future.value(Isar.getInstance());
  }

  Future<void> saveNode(EntityNode node) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.entityNodes.put(node); 
    });
  }

  Future<List<EntityNode>> getAllNodes() async {
    final isar = await db;
    return await isar.entityNodes.where().findAll();
  }

  Future<EntityNode?> getNodeById(int id) async {
    final isar = await db;
    return await isar.entityNodes.get(id);
  }

  Future<bool> deleteNode(int id) async {
    final isar = await db;
    return await isar.writeTxn(() async {
      return await isar.entityNodes.delete(id);
    });
  }
}