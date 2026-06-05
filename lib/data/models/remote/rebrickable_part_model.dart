/// Model for items inside the /lego/sets/{set_num}/parts/ endpoint
class RebrickablePartModel {
  final int id;
  final String elementId;
  final int quantity;
  final bool isSpare;
  final String partNum;
  final String partName;
  final String? partImgUrl;
  final String colorName;

  const RebrickablePartModel({
    required this.id,
    required this.elementId,
    required this.quantity,
    required this.isSpare,
    required this.partNum,
    required this.partName,
    this.partImgUrl,
    required this.colorName,
  });

  factory RebrickablePartModel.fromJson(Map<String, dynamic> json) {
    // Rebrickable nests part details and color details
    final partJson = json['part'] as Map<String, dynamic>;
    final colorJson = json['color'] as Map<String, dynamic>;

    return RebrickablePartModel(
      id: json['id'] as int,
      elementId:
          json['element_id'] as String? ??
          '', // Sometimes element_id can be null in older parts
      quantity: json['quantity'] as int,
      isSpare: json['is_spare'] as bool,
      partNum: partJson['part_num'] as String,
      partName: partJson['name'] as String,
      partImgUrl: partJson['part_img_url'] as String?,
      colorName: colorJson['name'] as String,
    );
  }
}
