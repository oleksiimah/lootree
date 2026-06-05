import 'package:lootree/domain/entities/local/enums.dart';

class ApiParameterBlueprint {
  final String id;
  final String label;
  final ApiParameterType type;

  /// A map of valid options if the type is [ApiParameterType.dropdown].
  /// The key is the internal API value, and the value is the display label.
  final Map<String, String>? options;

  const ApiParameterBlueprint({
    required this.id,
    required this.label,
    required this.type,
    this.options,
  });
}
