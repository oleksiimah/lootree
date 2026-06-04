/// Model for items inside the /lego/sets/{set_num}/minifigs/ endpoint
class RebrickableInventoryMinifigModel {
  final int id;
  final String setNum;
  final String setName;
  final int quantity;
  final String? setImgUrl;

  const RebrickableInventoryMinifigModel({
    required this.id,
    required this.setNum,
    required this.setName,
    required this.quantity,
    this.setImgUrl,
  });

  factory RebrickableInventoryMinifigModel.fromJson(Map<String, dynamic> json) {
    return RebrickableInventoryMinifigModel(
      id: json['id'] as int,
      setNum: json['set_num'] as String,
      setName: json['set_name'] as String,
      quantity: json['quantity'] as int,
      setImgUrl: json['set_img_url'] as String?,
    );
  }
}
