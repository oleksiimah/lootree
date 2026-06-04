/// Model for the /lego/sets/{set_num}/ endpoint
class RebrickableSetModel {
  final String setNum;
  final String name;
  final int year;
  final int themeId;
  final int numParts;
  final String? setImgUrl;

  const RebrickableSetModel({
    required this.setNum,
    required this.name,
    required this.year,
    required this.themeId,
    required this.numParts,
    this.setImgUrl,
  });

  factory RebrickableSetModel.fromJson(Map<String, dynamic> json) {
    return RebrickableSetModel(
      setNum: json['set_num'] as String,
      name: json['name'] as String,
      year: json['year'] as int,
      themeId: json['theme_id'] as int,
      numParts: json['num_parts'] as int,
      setImgUrl: json['set_img_url'] as String?,
    );
  }
}
