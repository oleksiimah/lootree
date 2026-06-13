import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/search_parameter_blueprint.dart';

enum CatalogItemFormStatus { initial, loading, success, failure }

class CatalogItemFormState extends Equatable {
  final CatalogItemFormStatus status;
  final CatalogItem? initialItem; // If null, we are in Create mode

  // Basic Fields
  final String name;
  final String? itemCode;
  final String? photoUrl;
  final List<String> tags;
  final int? defaultPurchasePrice;
  final int? defaultSellPrice;

  // Dynamic API Blueprint Fields (for linking to external sources)
  final List<SearchParameterBlueprint> blueprints;
  final Map<String, String> dynamicApiParams;

  final String? errorMessage;

  const CatalogItemFormState({
    this.status = CatalogItemFormStatus.initial,
    this.initialItem,
    this.name = '',
    this.itemCode,
    this.photoUrl,
    this.tags = const [],
    this.defaultPurchasePrice,
    this.defaultSellPrice,
    this.blueprints = const [],
    this.dynamicApiParams = const {},
    this.errorMessage,
  });

  /// Helper to determine if we are editing an existing item.
  bool get isEditing => initialItem != null;

  CatalogItemFormState copyWith({
    CatalogItemFormStatus? status,
    CatalogItem? initialItem,
    String? name,
    String? itemCode,
    String? photoUrl,
    List<String>? tags,
    int? defaultPurchasePrice,
    int? defaultSellPrice,
    List<SearchParameterBlueprint>? blueprints,
    Map<String, String>? dynamicApiParams,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return CatalogItemFormState(
      status: status ?? this.status,
      initialItem: initialItem ?? this.initialItem,
      name: name ?? this.name,
      itemCode: itemCode ?? this.itemCode,
      photoUrl: photoUrl ?? this.photoUrl,
      tags: tags ?? this.tags,
      defaultPurchasePrice: defaultPurchasePrice ?? this.defaultPurchasePrice,
      defaultSellPrice: defaultSellPrice ?? this.defaultSellPrice,
      blueprints: blueprints ?? this.blueprints,
      dynamicApiParams: dynamicApiParams ?? this.dynamicApiParams,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    initialItem,
    name,
    itemCode,
    photoUrl,
    tags,
    defaultPurchasePrice,
    defaultSellPrice,
    blueprints,
    dynamicApiParams,
    errorMessage,
  ];
}
