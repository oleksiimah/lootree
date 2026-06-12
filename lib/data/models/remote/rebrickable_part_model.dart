/// Model for items inside the /lego/sets/{set_num}/parts/ endpoint
/// and standalone /parts/{id}/ endpoint.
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
    // Rebrickable might nest part/color details or return them flat
    final partJson = json['part'] as Map<String, dynamic>?;
    final colorJson = json['color'] as Map<String, dynamic>?;

    return RebrickablePartModel(
      id: json['id'] as int? ?? 0,
      elementId: json['element_id'] as String? ?? '',
      quantity: json['quantity'] as int? ?? 1,
      isSpare: json['is_spare'] as bool? ?? false,
      partNum:
          partJson?['part_num'] as String? ?? json['part_num'] as String? ?? '',
      partName:
          partJson?['name'] as String? ?? json['name'] as String? ?? 'Unknown',
      partImgUrl:
          partJson?['part_img_url'] as String? ??
          json['part_img_url'] as String?,
      colorName: colorJson?['name'] as String? ?? 'Unknown',
    );
  }
}
