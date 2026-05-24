import 'package:isar_community/isar.dart';

part 'entity_node.g.dart';

enum LogicalType { 
  and, 
  or, 
  leaf 
}

enum SourceType { 
  apiBricklink, 
  manual 
}

@collection
class EntityNode {
  Id id = Isar.autoIncrement;

  late String name;
  List<String> tags = [];
  
  @Enumerated(EnumType.name)
  late LogicalType logicalType; 

  int? parentId;
  List<int> childrenIds = [];
  
  int requiredQuantity = 1;
  int ownedQuantity = 0; 

  List<ItemVariation> variations = [];

  String? notes;
  late DateTime createdAt;
  late DateTime updatedAt;
}

@embedded
class ItemVariation {
  @Enumerated(EnumType.name)
  SourceType? sourceType; 
  
  String? apiId; 
  String? photoUrl; 
  String? title; 
  double? priceNew;
  double? priceUsed;
}